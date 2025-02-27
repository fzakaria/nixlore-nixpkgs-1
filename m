From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-composite-blur: 1.1.0 -> 1.5.0
Date: Thu, 27 Feb 2025 14:05:11 +0000
Message-ID: <385558.patch.e36a2c1442d6@nixpkgs.nixlore.dev>
In-Reply-To: <385558@nixpkgs.nixlore.dev>
References: <385558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385558/commits/e36a2c1442d6c49592fe19f77d20a2846012df69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/obs-composite-blur.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
index c5799c37924e..1d97b3bf8118 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
@@ -6,15 +6,15 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-composite-blur";
-  version = "1.1.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "FiniteSingularity";
     repo = "obs-composite-blur";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-icn0X+c7Uf0nTFaVDVTPi26sfWTSeoAj7+guEn9gi9Y=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/fGLsbChaxhnBBwVJXEGRcjni80p9lI5no45nrp2csM=";
   };
 
   buildInputs = [
@@ -32,12 +32,12 @@ stdenv.mkDerivation rec {
     rm -rf "$out/obs-plugins" "$out/data"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Comprehensive blur plugin for OBS that provides several different blur algorithms, and proper compositing";
     homepage = "https://github.com/FiniteSingularity/obs-composite-blur";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ GaetanLepage ];
-    mainProgram = "obs-composite-blur";
-    platforms = platforms.linux;
+    changelog = "https://github.com/FiniteSingularity/obs-composite-blur/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.linux;
   };
-}
+})
