From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.curses:_1.0.8_=E2=86=92_1.0.11?=
Date: Fri, 31 Jan 2025 13:11:06 +0000
Message-ID: <378268.patch.20d99bbccdec@nixpkgs.nixlore.dev>
In-Reply-To: <378268@nixpkgs.nixlore.dev>
References: <378268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378268/commits/20d99bbccdec2bc8f9ea7fa7e15c45f21062a445
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/curses/default.nix          | 42 +++++++------------
 1 file changed, 14 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/ocaml-modules/curses/default.nix b/pkgs/development/ocaml-modules/curses/default.nix
index 7825a51b92b1..dea0a2f0d985 100644
--- a/pkgs/development/ocaml-modules/curses/default.nix
+++ b/pkgs/development/ocaml-modules/curses/default.nix
@@ -1,49 +1,35 @@
 {
   lib,
-  stdenv,
+  buildDunePackage,
   fetchFromGitHub,
-  ocaml,
-  findlib,
   ncurses,
+  dune-configurator,
+  pkg-config,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "ocaml-curses";
-  version = "1.0.8";
+buildDunePackage rec {
+  pname = "curses";
+  version = "1.0.11";
+
+  minimalOCamlVersion = "4.06";
 
   src = fetchFromGitHub {
     owner = "mbacarella";
     repo = "curses";
     rev = version;
-    sha256 = "0yy3wf8i7jgvzdc40bni7mvpkvclq97cgb5fw265mrjj0iqpkqpd";
+    hash = "sha256-tjBOv7RARDzBShToNLL9LEaU/Syo95MfwZunFsyN4/Q=";
   };
 
-  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ dune-configurator ];
 
   propagatedBuildInputs = [ ncurses ];
 
-  nativeBuildInputs = [
-    ocaml
-    findlib
-  ];
-
-  # Fix build for recent ncurses versions
-  env.NIX_CFLAGS_COMPILE = "-DNCURSES_INTERNALS=1";
-
-  createFindlibDestdir = true;
-
-  postPatch = ''
-    substituteInPlace curses.ml --replace "pp gcc" "pp $CC"
-  '';
-
-  buildPhase = "make all opt";
-
-  meta = with lib; {
+  meta = {
     description = "OCaml Bindings to curses/ncurses";
     homepage = "https://github.com/mbacarella/curses";
-    license = licenses.lgpl21Plus;
+    license = lib.licenses.lgpl21Plus;
     changelog = "https://github.com/mbacarella/curses/raw/${version}/CHANGES";
-    maintainers = [ ];
-    inherit (ocaml.meta) platforms;
+    maintainers = [ lib.maintainers.vbgl ];
   };
 }
