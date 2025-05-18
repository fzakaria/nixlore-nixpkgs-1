From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpwn: 0.5.8git -> 0.5.8-unstable-2024-04-01
Date: Sun, 18 May 2025 12:58:17 +0000
Message-ID: <408376.patch.332363424a5b@nixpkgs.nixlore.dev>
In-Reply-To: <408376@nixpkgs.nixlore.dev>
References: <408376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408376/commits/332363424a5be4d1d84e039c026fb1bf39a8e70f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes build on GCC 14
ZHF #403336

(cherry picked from commit 2963caeb13f2117b457c2a818f861cbcb0cda73a)
---
 pkgs/by-name/xp/xpwn/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xp/xpwn/package.nix b/pkgs/by-name/xp/xpwn/package.nix
index 16d78b2c2f3f..24f2e9eb1e52 100644
--- a/pkgs/by-name/xp/xpwn/package.nix
+++ b/pkgs/by-name/xp/xpwn/package.nix
@@ -12,19 +12,25 @@
 
 stdenv.mkDerivation {
   pname = "xpwn";
-  version = "0.5.8git";
+  version = "0.5.8-unstable-2024-04-01";
 
   src = fetchFromGitHub {
     owner = "planetbeing";
     repo = "xpwn";
-    rev = "ac362d4ffe4d0489a26144a1483ebf3b431da899";
-    sha256 = "1qw9vbk463fpnvvvfgzxmn9add2p30k832s09mlycr7z1hrh3wyf";
+    rev = "20c32e5c12d1b22a9d55a59a0ff6267f539b77f4";
+    hash = "sha256-wOSIaeNjZOKoeL4padP6UWY1O75qqHuFuSMrdCOLI2s=";
   };
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: ../ipsw-patch/libxpwn.a(libxpwn.c.o):(.bss+0x4): multiple definition of
-  #     `endianness'; CMakeFiles/xpwn-bin.dir/src/xpwn.cpp.o:(.bss+0x0): first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Workaround build failure on -fno-common toolchains:
+    #   ld: ../ipsw-patch/libxpwn.a(libxpwn.c.o):(.bss+0x4): multiple definition of
+    #     `endianness'; CMakeFiles/xpwn-bin.dir/src/xpwn.cpp.o:(.bss+0x0): first defined here
+    "-fcommon"
+
+    # Fix build on GCC 14
+    "-Wno-implicit-int"
+    "-Wno-incompatible-pointer-types"
+  ];
 
   preConfigure = ''
     rm BUILD # otherwise `mkdir build` fails on case insensitive file systems
