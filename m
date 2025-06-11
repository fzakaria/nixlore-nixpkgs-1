From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] glycin-loaders: fetch source with gitlab, vendor from crates.io
Date: Wed, 11 Jun 2025 15:50:05 +0000
Message-ID: <415883.patch.b8385cd6c390@nixpkgs.nixlore.dev>
In-Reply-To: <415883@nixpkgs.nixlore.dev>
References: <415883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415883/commits/b8385cd6c39061eba2b43c9e21ad0a9e3cd314bd
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed in order to split this package into `glycin-loaders` and
`libglycin` later.
---
 .../gl/glycin-loaders/fix-glycin-paths.patch  |  6 ++---
 pkgs/by-name/gl/glycin-loaders/package.nix    | 22 +++++++++++++++----
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch b/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
index 27b4b1401588..73ed9ef9b933 100644
--- a/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
+++ b/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
@@ -1,7 +1,7 @@
-diff --git a/vendor/glycin/src/sandbox.rs b/vendor/glycin/src/sandbox.rs
+diff --git a/glycin/src/sandbox.rs b/glycin/src/sandbox.rs
 index 08db832..4f44b21 100644
---- a/vendor/glycin/src/sandbox.rs
-+++ b/vendor/glycin/src/sandbox.rs
+--- a/glycin/src/sandbox.rs
++++ b/glycin/src/sandbox.rs
 @@ -202,7 +202,7 @@ impl Sandbox {
  
                  args.push(self.exec());
diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 30cb241f5dec..c4b8be9ea16f 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -1,7 +1,8 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  rustPlatform,
+  fetchFromGitLab,
   replaceVars,
   bubblewrap,
   cairo,
@@ -26,9 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "glycin-loaders";
   version = "1.2.1";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-zMV46aPoPQ3BU1c30f2gm6qVxxZ/Xl7LFfeGZUCU7tU=";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "glycin";
+    rev = "1.2.1";
+    hash = "sha256-M4DcWLE40OPB7zIkv4uLj6xTac3LTDcZ2uAO2S/cUz4=";
   };
 
   patches = [
@@ -39,6 +43,15 @@ stdenv.mkDerivation (finalAttrs: {
     finalAttrs.passthru.glycinPathsPatch
   ];
 
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    hash = "sha256-iNSpLvIi3oZKSRlkwkDJp5i8MdixRvmWIOCzbFHIdHw=";
+  };
+
   nativeBuildInputs = [
     cargo
     gettext # for msgfmt
@@ -47,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     rustc
+    rustPlatform.cargoSetupHook
   ];
 
   buildInputs = [
