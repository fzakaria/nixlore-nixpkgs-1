From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengothic: 0.80-unstable-09-10-2024 -> 1.0.3010
Date: Sun, 19 Jan 2025 22:53:11 +0000
Message-ID: <375179.patch.9137365b3dbb@nixpkgs.nixlore.dev>
In-Reply-To: <375179@nixpkgs.nixlore.dev>
References: <375179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375179/commits/9137365b3dbb6c1a213c57b494c823bb17de7719
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengothic/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index 3c61f32a9526..b7871008cd5d 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -9,21 +9,22 @@
   libglvnd,
   makeWrapper,
   ninja,
+  nix-update-script,
   stdenv,
   vulkan-headers,
   vulkan-loader,
   vulkan-validation-layers,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opengothic";
-  version = "0.80-unstable-09-10-2024";
+  version = "1.0.3010";
 
   src = fetchFromGitHub {
     owner = "Try";
     repo = "OpenGothic";
-    rev = "0db60b0a956e2a2f365aa3a8bdbe366be198e641";
+    tag = "opengothic-v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Hf3B7B4CaW/GsTcYs0PChpPfA9aK41pPJkImtUDgoKc=";
+    hash = "sha256-ELDuyoAZmulMjFFctuCmdKDUMtrbVVndJxIf9Xo82N4=";
   };
 
   outputs = [
@@ -48,11 +49,20 @@ stdenv.mkDerivation {
     vulkan-validation-layers
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "-Werror" ""
+  '';
+
   postFixup = ''
     wrapProgram $out/bin/Gothic2Notr \
       --set LD_PRELOAD "${lib.getLib alsa-lib}/lib/libasound.so.2"
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^opengothic-v(.*)$" ];
+  };
+
   meta = {
     description = "Open source re-implementation of Gothic 2: Night of the Raven";
     homepage = "https://github.com/Try/OpenGothic";
@@ -61,4 +71,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     mainProgram = "Gothic2Notr";
   };
-}
+})
