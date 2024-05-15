From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] alt-tab-macos: add updateScript
Date: Wed, 15 May 2024 20:48:16 +0000
Message-ID: <312038.patch.e270539a8dff@nixpkgs.nixlore.dev>
In-Reply-To: <312038@nixpkgs.nixlore.dev>
References: <312038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312038/commits/e270539a8dffb65a814f6cb70a83ee0a4a864c22
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alt-tab-macos/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 44fdbe05d7b9..84cc705dd5b9 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  gitUpdater,
   unzip,
 }:
 
@@ -27,6 +28,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/lwouis/alt-tab-macos";
+    rev-prefix = "v";
+  };
+
   meta = with lib; {
     description = "Windows alt-tab on macOS";
     homepage = "https://alt-tab-macos.netlify.app";
