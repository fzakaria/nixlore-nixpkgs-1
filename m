From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] arc-browser: fix darwin bundle
Date: Tue, 09 Jul 2024 11:18:14 +0000
Message-ID: <325812.patch.376288f33d2a@nixpkgs.nixlore.dev>
In-Reply-To: <325812@nixpkgs.nixlore.dev>
References: <325812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325812/commits/376288f33d2a5d825c641fc290bbc5da9bc1be48
X-GitHub-Login: trsteel88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 53d07c4ffc88bbbb02a3d9a0be4b42ccf2d21432)
---
 pkgs/by-name/ar/arc-browser/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index afcd89b3669e..6367a0ea83e5 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -29,6 +29,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  dontFixup = true;
+
   passthru.updateScript = lib.getExe (writeShellApplication {
     name = "arc-browser-update-script";
     runtimeInputs = [ curl common-updater-scripts ];
