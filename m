From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayclip: fix update script
Date: Wed, 01 Jan 2025 06:55:51 +0000
Message-ID: <369880.patch.83a22308d564@nixpkgs.nixlore.dev>
In-Reply-To: <369880@nixpkgs.nixlore.dev>
References: <369880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369880/commits/83a22308d564d0949c8188acc9586623555bafe4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wayclip/package.nix b/pkgs/by-name/wa/wayclip/package.nix
index 43e75ad16b87..d5279ddce99b 100644
--- a/pkgs/by-name/wa/wayclip/package.nix
+++ b/pkgs/by-name/wa/wayclip/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromSourcehut,
-  nix-update-script,
+  gitUpdater,
   wayland,
   wayland-scanner,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = gitUpdater { };
   };
 
   meta = {
