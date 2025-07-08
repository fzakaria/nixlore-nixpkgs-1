From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grim: 1.4.1 -> 1.5.0
Date: Tue, 08 Jul 2025 09:03:40 +0000
Message-ID: <423437.patch.d4209774aa40@nixpkgs.nixlore.dev>
In-Reply-To: <423437@nixpkgs.nixlore.dev>
References: <423437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423437/commits/d4209774aa40e8b5d13ef2018fcae98d4a592624
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grim/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/grim/package.nix b/pkgs/by-name/gr/grim/package.nix
index 7a226b0884e5..45017b3c3158 100644
--- a/pkgs/by-name/gr/grim/package.nix
+++ b/pkgs/by-name/gr/grim/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromSourcehut,
+  fetchFromGitLab,
   libjpeg,
   libpng,
   meson,
@@ -16,15 +16,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "grim";
-  version = "1.4.1";
+  version = "1.5.0";
 
-  src = fetchFromSourcehut {
-    owner = "~emersion";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "emersion";
     repo = "grim";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5csJqRLNqhyeXR4dEQtnPUSwuZ8oY+BIt6AVICkm1+o=";
+    hash = "sha256-oPo6zrS3gCnviIK0+gPvtal+6c7fNFWtXnAA0YfaS+U=";
   };
 
+  depsBuildBuild = [
+    # To find wayland-scanner
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -46,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   meta = {
-    homepage = "https://sr.ht/~emersion/grim";
+    homepage = "https://gitlab.freedesktop.org/emersion/grim";
     description = "Grab images from a Wayland compositor";
     license = lib.licenses.mit;
     mainProgram = "grim";
