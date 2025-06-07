From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librashader: add updateScript
Date: Sat, 07 Jun 2025 18:57:27 +0000
Message-ID: <414820.patch.13df5fa80de5@nixpkgs.nixlore.dev>
In-Reply-To: <414820@nixpkgs.nixlore.dev>
References: <414820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414820/commits/13df5fa80de58dbdf167b6447f6152c474957d46
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librashader/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/librashader/package.nix b/pkgs/by-name/li/librashader/package.nix
index b237f7a3fd92..12e49d5c5919 100644
--- a/pkgs/by-name/li/librashader/package.nix
+++ b/pkgs/by-name/li/librashader/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   lib,
+  nix-update-script,
   rustPlatform,
   stdenv,
 }:
@@ -58,6 +59,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       runHook postInstall
     '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "librashader-v(.*)"
+    ];
+  };
+
   meta = {
     description = "RetroArch Shaders for All";
     homepage = "https://github.com/SnowflakePowered/librashader";
