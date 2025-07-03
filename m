From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] 3dpong: fix darwin and cross-compiled builds
Date: Thu, 03 Jul 2025 16:32:12 +0000
Message-ID: <422140.patch.ae43e79b6860@nixpkgs.nixlore.dev>
In-Reply-To: <422140@nixpkgs.nixlore.dev>
References: <422140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422140/commits/ae43e79b68602e4f56054ecf02f9ffe0e53ded73
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pong3d/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pong3d/package.nix b/pkgs/by-name/po/pong3d/package.nix
index d94b42d23303..944ba4f0e253 100644
--- a/pkgs/by-name/po/pong3d/package.nix
+++ b/pkgs/by-name/po/pong3d/package.nix
@@ -34,12 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libX11 ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [
+    "PREFIX=$(out)"
+    "CC=${stdenv.cc.targetPrefix}cc" # fix darwin and cross-compiled builds
+  ];
 
   meta = {
     homepage = "http://www.newbreedsoftware.com/3dpong/";
     description = "One or two player 3d sports game based on Pong from Atari";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
