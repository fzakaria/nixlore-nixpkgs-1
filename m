From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkdeveloptool-pine64: unstable-2021-09-04 -> unstable-2023-06-06
Date: Sun, 22 Dec 2024 22:51:35 +0000
Message-ID: <367482.patch.00af9c8002bb@nixpkgs.nixlore.dev>
In-Reply-To: <367482@nixpkgs.nixlore.dev>
References: <367482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367482/commits/00af9c8002bbea414674ac83a27274483b6adc9d
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkdeveloptool-pine64/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
index fd46328ebe0e..ae3d81c760f6 100644
--- a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
+++ b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  rev = "cce7d2a5c4efd4e7727c440868141229354b327b";
+  rev = "17823e99898131a234ccdb39ad114dbaeebb7fc3";
 in
 stdenv.mkDerivation {
   pname = "rkdeveloptool";
@@ -19,13 +19,13 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/archive/${rev}/rkdeveloptool-${rev}.tar.gz";
-    sha256 = "sha256-u/x1Y1zZ19SYwNLVAvpqjH247RijyDJ1HTDWIsmqlFk=";
+    hash = "sha256-KbNjuRb6/FTTInxXVYVTtCfEKZJC/aBdtkZDkDu+rKE=";
   };
 
   postPatch = ''
     substituteInPlace meson.build --replace \
       "udev_rules_dir = udev.get_pkgconfig_variable('udevdir') + '/rules.d'" \
-      "udev_rules_dir = '$out/lib/udev'"
+      "udev_rules_dir = '$out/lib/udev/rules.d'"
   '';
 
   nativeBuildInputs = [
