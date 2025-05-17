From: =?utf-8?q?Tim_H=C3=A4ring?= <tim.haering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-server: fix build error
Date: Sat, 17 May 2025 18:39:50 +0000
Message-ID: <408090.patch.f103e4d69553@nixpkgs.nixlore.dev>
In-Reply-To: <408090@nixpkgs.nixlore.dev>
References: <408090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408090/commits/f103e4d69553ea04b8410bae449b6d0c1f5cb17f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e89b5e133474308db80a058b38b2eeaa85d4a63)
---
 pkgs/applications/office/trilium/server.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/office/trilium/server.nix b/pkgs/applications/office/trilium/server.nix
index e96025aabc9c..4b1770dbd3d8 100644
--- a/pkgs/applications/office/trilium/server.nix
+++ b/pkgs/applications/office/trilium/server.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation {
   inherit version;
   meta = metaCommon // {
     platforms = [ "x86_64-linux" ];
+    mainProgram = "trilium-server";
   };
 
   src = fetchurl serverSource;
@@ -50,6 +51,12 @@ stdenv.mkDerivation {
     exec ./node/bin/node src/www
     EOF
     chmod a+x $out/bin/trilium-server
+
+    # ERROR: noBrokenSymlinks: found 4 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
+    unlink $out/share/trilium-server/node/bin/npx
+    unlink $out/share/trilium-server/node/bin/npm
+    unlink $out/share/trilium-server/node_modules/.bin/electron
+    unlink $out/share/trilium-server/node_modules/.bin/electron-installer-debian
   '';
 
   passthru.tests = {
