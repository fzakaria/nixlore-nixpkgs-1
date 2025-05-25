From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eduke32: automatically update VC_REV
Date: Sun, 25 May 2025 18:01:51 +0000
Message-ID: <410876.patch.c2fcace1ac06@nixpkgs.nixlore.dev>
In-Reply-To: <410876@nixpkgs.nixlore.dev>
References: <410876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410876/commits/c2fcace1ac068de1f603993a64c5b0f56c873e34
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index bcafef63bade..adc9bca5de40 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -33,7 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "terminx";
     repo = "eduke32";
     rev = "b8759847124c2c53a165a02efef4a0c778674baf";
-    hash = "sha256-PudO6EKCh6UpoY6GT/J0hkVteKNIAO4Q454jIzaegMg=";
+    hash = "sha256-+XaIoCP6TA5QMzs/VxXIv1NP8X4i9rIm6iw+pFH8Q6Q=";
+    deepClone = true;
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+      git rev-list --count HEAD > VC_REV
+      rm -rf .git
+    '';
   };
 
   patches = [
@@ -83,8 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "SDLCONFIG=${SDL2}/bin/sdl2-config"
-    # git rev-list --count HEAD
-    "VC_REV=10619"
     "VC_HASH=${lib.substring 0 9 finalAttrs.src.rev}"
     "VC_BRANCH=master"
   ];
@@ -94,6 +99,10 @@ stdenv.mkDerivation (finalAttrs: {
     "sw"
   ];
 
+  preConfigure = ''
+    appendToVar makeFlags "VC_REV=$(cat VC_REV)"
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "eduke32";
