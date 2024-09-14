From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libtool: Fix eval
Date: Sat, 14 Sep 2024 17:09:05 +0000
Message-ID: <341882.patch.64e34e9d00f7@nixpkgs.nixlore.dev>
In-Reply-To: <341882@nixpkgs.nixlore.dev>
References: <341882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341882/commits/64e34e9d00f7a10bed42bba5075060b9902aa6a0
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `broken` because using `pkgsHostTarget.stdenv.mkDerivation` instead of `stdenv.mkDerivation`
Will have the correct paths and variables in `pkgsCross.aarch64-multiplatform.libtool`.
---
 pkgs/development/tools/misc/libtool/libtool2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index e79cd06a9d74..4526fa0db1b8 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -16,7 +16,9 @@
 # compiler is available during the configure, because otherwise libtool will
 # attempt to call the x86 compiler when it is used to cross-compile something.
 
-pkgsHostTarget.targetPackages.stdenv.mkDerivation rec {
+# `or` is because when cross-compiling `pkgsHostTarget.targetPackages.stdenv` will only have `cc`
+
+(pkgsHostTarget.targetPackages.stdenv.mkDerivation or pkgsHostTarget.stdenv.mkDerivation) rec {
   pname = "libtool";
   version = "2.4.7";
 
@@ -77,7 +79,5 @@ pkgsHostTarget.targetPackages.stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = platforms.unix;
     mainProgram = "libtool";
-    # Actually cross-compiling libtool is broken
-    broken = stdenv.buildPlatform != stdenv.hostPlatform;
   };
 }
