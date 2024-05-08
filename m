From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ocamlPackages.gd4o: remove, ocamlPackages.gd: init at 1.1
Date: Wed, 08 May 2024 13:39:26 +0000
Message-ID: <310112.patch.19fead777ddd@nixpkgs.nixlore.dev>
In-Reply-To: <310112@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112/commits/19fead777ddda9d57789a52a724c046adc39f364
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gd/default.nix | 23 ++++++++++
 .../ocaml-modules/gd4o/default.nix            | 42 -------------------
 pkgs/tools/audio/liquidsoap/full.nix          |  2 +-
 pkgs/top-level/ocaml-packages.nix             |  3 +-
 4 files changed, 26 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/gd/default.nix
 delete mode 100644 pkgs/development/ocaml-modules/gd4o/default.nix

diff --git a/pkgs/development/ocaml-modules/gd/default.nix b/pkgs/development/ocaml-modules/gd/default.nix
new file mode 100644
index 000000000000..86817f05abb7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gd/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildDunePackage, fetchFromGitHub, dune-configurator, gd }:
+
+buildDunePackage rec {
+  pname = "gd";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "savonet";
+    repo = "ocaml-gd";
+    rev = "v${version}";
+    sha256 = "sha256-78cqxVEappTybRLk7Y6vW1POvZKFIxtGNVcmkKq9GEE=";
+  };
+
+  buildInputs = [ dune-configurator ];
+  propagatedBuildInputs = [ gd ];
+
+  meta = with lib; {
+    homepage = "https://github.com/savonet/ocaml-gd";
+    description = "OCaml bindings for gd";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ dandellion ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/gd4o/default.nix b/pkgs/development/ocaml-modules/gd4o/default.nix
deleted file mode 100644
index f3206c2385a3..000000000000
--- a/pkgs/development/ocaml-modules/gd4o/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, stdenv, fetchurl, ocaml, gd, freetype, findlib, zlib, libpng, libjpeg }:
-
-lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
-  "gd4o is not available for OCaml ${ocaml.version}"
-
-stdenv.mkDerivation rec {
-  pname = "ocaml${ocaml.version}-gd4o";
-  version = "1.0a5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gd4o/gd4o/1.0%20Alpha%205/gd4o-1.0a5.tar.gz";
-    sha256 = "1vbyakz7byvxmqf3hj68rw15b4kb94ppcnhvmjv38rsyg05bc47s";
-  };
-
-  buildInputs = [ ocaml findlib libjpeg libpng ];
-  propagatedBuildInputs = [ gd zlib freetype ];
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  preInstall = ''
-    mkdir -p $OCAMLFIND_DESTDIR/stublibs
-  '';
-
-  buildFlags = [ "all" "opt" ];
-
-  checkPhase = ''
-    runHook preCheck
-    make test.opt
-    runHook postCheck
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://sourceforge.net/projects/gd4o/";
-    description = "OCaml wrapper for the GD graphics library";
-    license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ dandellion ];
-  };
-}
diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
index 89e0ba15dd68..e32242f6cd71 100644
--- a/pkgs/tools/audio/liquidsoap/full.nix
+++ b/pkgs/tools/audio/liquidsoap/full.nix
@@ -99,7 +99,7 @@ stdenv.mkDerivation {
     ocamlPackages.fdkaac
     ocamlPackages.flac
     ocamlPackages.frei0r
-    ocamlPackages.gd4o
+    ocamlPackages.gd
     ocamlPackages.graphics
     ocamlPackages.imagelib
     ocamlPackages.inotify
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 74661127c3d7..74aa545f2b85 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -566,7 +566,8 @@ let
 
     gapi-ocaml = callPackage ../development/ocaml-modules/gapi-ocaml { };
 
-    gd4o = callPackage ../development/ocaml-modules/gd4o { };
+    gd4o = throw "ocamlPackages.gd4o is not maintained, use ocamlPackages.gd instead";
+    gd = callPackage ../development/ocaml-modules/gd { inherit (pkgs) gd; };
 
     gen = callPackage ../development/ocaml-modules/gen { };
 
