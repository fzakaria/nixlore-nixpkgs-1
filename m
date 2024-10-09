From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] ocamlPackages.nbd: init at 1.20.2
Date: Wed, 09 Oct 2024 08:50:41 +0000
Message-ID: <347446.patch.b1da506bd4a1@nixpkgs.nixlore.dev>
In-Reply-To: <347446@nixpkgs.nixlore.dev>
References: <347446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347446/commits/b1da506bd4a12355d97b0b30eea5ccdc5a4adeca
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnbd/package.nix | 33 ++++++++++++++++++++++++------
 pkgs/top-level/ocaml-packages.nix  |  5 +++++
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
index 8eff742e1c47..76e94bcf0475 100644
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -6,13 +6,19 @@
   pkg-config,
   perl,
   buildPythonBindings ? false,
+  buildOcamlBindings ? false,
+  ocamlPackages,
   python3,
   libxml2,
   fuse,
   fuse3,
   gnutls,
+  autoreconfHook,
 }:
 
+lib.throwIf (buildOcamlBindings && !lib.versionAtLeast ocamlPackages.ocaml.version "4.05")
+  "OCaml binding are not available for OCaml < 4.05"
+
 stdenv.mkDerivation rec {
   pname = "libnbd";
   version = "1.20.2";
@@ -22,11 +28,21 @@ stdenv.mkDerivation rec {
     hash = "sha256-7DgviwGPPLccTPvomyH+0CMknXmR2wENsxpXD97OP84=";
   };
 
-  nativeBuildInputs = [
-    bash-completion
-    pkg-config
-    perl
-  ] ++ lib.optionals buildPythonBindings [ python3 ];
+  nativeBuildInputs =
+    [
+      bash-completion
+      pkg-config
+      perl
+      autoreconfHook
+    ]
+    ++ lib.optionals buildPythonBindings [ python3 ]
+    ++ lib.optionals buildOcamlBindings (
+      with ocamlPackages;
+      [
+        findlib
+        ocaml
+      ]
+    );
 
   buildInputs = [
     fuse
@@ -35,6 +51,11 @@ stdenv.mkDerivation rec {
     libxml2
   ];
 
+  postPatch = lib.optionalString buildOcamlBindings ''
+    substituteInPlace ocaml/Makefile.am \
+        --replace-fail '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib'
+  '';
+
   configureFlags = lib.optionals buildPythonBindings [
     "--with-python-installdir=${placeholder "out"}/${python3.sitePackages}"
   ];
@@ -75,4 +96,4 @@ stdenv.mkDerivation rec {
 }
 # TODO: package the 1.6-stable version too
 # TODO: git version needs ocaml
-# TODO: bindings for go and ocaml
+# TODO: bindings for go
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 31a17e4c260a..2df26252524f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1229,6 +1229,11 @@ let
 
     ### N ###
 
+    nbd = pkgs.libnbd.override {
+      ocamlPackages = self;
+      buildOcamlBindings = true;
+    };
+
     netchannel = callPackage ../development/ocaml-modules/netchannel { };
 
     ninja_utils = callPackage ../development/ocaml-modules/ninja_utils { };
