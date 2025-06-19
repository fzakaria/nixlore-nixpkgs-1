From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lifeograph: remove absolute path in desktop entries
Date: Thu, 19 Jun 2025 05:20:38 +0000
Message-ID: <418063.patch.fde03ee5ad53@nixpkgs.nixlore.dev>
In-Reply-To: <418063@nixpkgs.nixlore.dev>
References: <418063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418063/commits/fde03ee5ad53d78aa8718e6ed7a7e39cf9f99a1e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lifeograph/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
index 4e5b9f0caad5..536b7a7bb3c8 100644
--- a/pkgs/by-name/li/lifeograph/package.nix
+++ b/pkgs/by-name/li/lifeograph/package.nix
@@ -40,11 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     libshumate
   ];
 
-  postInstall = ''
-    substituteInPlace $out/share/applications/net.sourceforge.Lifeograph.desktop \
-      --replace-fail "Exec=" "Exec=$out/bin/"
-  '';
-
   meta = {
     homepage = "https://lifeograph.sourceforge.net/doku.php?id=start";
     description = "Off-line and private journal and note taking application";
