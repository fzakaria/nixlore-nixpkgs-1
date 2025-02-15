From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] man-pages: remove use of with lib;
Date: Sat, 15 Feb 2025 18:47:21 +0000
Message-ID: <382390.patch.569d2da01d96@nixpkgs.nixlore.dev>
In-Reply-To: <382390@nixpkgs.nixlore.dev>
References: <382390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382390/commits/569d2da01d963edd64f9a21fcd5c789b25a03463
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-pages/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index 66634bbc9f31..f7910b6e0c04 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -31,11 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Linux development manual pages";
     homepage = "https://www.kernel.org/doc/man-pages/";
-    license = licenses.gpl2Plus;
-    platforms = with platforms; unix;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
     priority = 30; # if a package comes with its own man page, prefer it
   };
 })
