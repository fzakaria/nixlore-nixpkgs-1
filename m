From: "Joshua Perry" <josh@6bit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: propagate lcms2 dependency
Date: Thu, 20 Mar 2025 21:44:07 +0000
Message-ID: <391677.patch.3386e675e701@nixpkgs.nixlore.dev>
In-Reply-To: <391677@nixpkgs.nixlore.dev>
References: <391677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391677/commits/3386e675e7018b897d77b48fe98e071ca18bea43
X-GitHub-Login: joshperry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting an error configuring ladybird which uses libjxl but doesn't
directly depend on lcms2.

```
--   Found libjxl, version 0.11.1
Package 'lcms2', required by 'libjxl_cms', not found
Package lcms2 was not found in the pkg-config search path.
Perhaps you should add the directory containing `lcms2.pc'
to the PKG_CONFIG_PATH environment variable
```
---
 pkgs/by-name/li/libjxl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index e9860f5867f2..6c1c692d06eb 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -79,7 +79,6 @@ stdenv.mkDerivation rec {
   # conclusively in its README or otherwise; they can best be determined
   # by checking the CMake output for "Could NOT find".
   buildInputs = [
-    lcms2
     giflib
     gperftools # provides `libtcmalloc`
     gtest
@@ -93,6 +92,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     brotli
+    lcms2
     libhwy
   ];
 
