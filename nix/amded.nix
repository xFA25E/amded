{
  lib,
  stdenv,
  pkg-config,
  jsoncpp,
  libb64,
  taglib,
  zlib,
  src,
}:
stdenv.mkDerivation {
  pname = "amded";
  version = lib.head (lib.match
    ".*\n#define VERSION \"([.0-9]+)\".*"
    (builtins.readFile "${src}/amded.h"));
  inherit src;
  nativeBuildInputs = [pkg-config];
  buildInputs = [jsoncpp libb64 taglib zlib];
  makeFlags = ["PREFIX=$(out)"];
  ADDTOCXXFLAGS = "-Wno-deprecated-declarations -DBUFFERSIZE=BUFSIZ";
}
