From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] dxvk: use `dxvk_3` on Darwin
Date: Wed, 09 Dec 2026 18:41:41 +0000
Message-ID: <599963.patch.2c28f94e64c1@nixpkgs.nixlore.dev>
In-Reply-To: <599963@nixpkgs.nixlore.dev>
References: <599963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599963/commits/2c28f94e64c17fdaedf7c4f264a6da2fb0dd4c97
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxvk/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
index c735ce12b459..9169cdf18158 100644
--- a/pkgs/by-name/dx/dxvk/package.nix
+++ b/pkgs/by-name/dx/dxvk/package.nix
@@ -22,17 +22,8 @@ stdenvNoCC.mkDerivation (
     pkgsMingw32 = useWin32ThreadModel pkgsCross.mingw-msvcrt-i686;
     pkgsMingwW64 = useWin32ThreadModel pkgsCross.mingw-msvcrt-x86_64;
 
-    dxvk32 =
-      if stdenvNoCC.hostPlatform.isDarwin then
-        pkgsMingw32.dxvk_1.override { enableDarwinCompat = true; }
-      else
-        pkgsMingw32.dxvk_3;
-
-    dxvk64 =
-      if stdenvNoCC.hostPlatform.isDarwin then
-        pkgsMingwW64.dxvk_1.override { enableDarwinCompat = true; }
-      else
-        pkgsMingwW64.dxvk_3;
+    dxvk32 = pkgsMingw32.dxvk_3.override { enableDarwinCompat = stdenvNoCC.hostPlatform.isDarwin; };
+    dxvk64 = pkgsMingwW64.dxvk_3.override { enableDarwinCompat = stdenvNoCC.hostPlatform.isDarwin; };
   in
   {
     pname = "dxvk";
