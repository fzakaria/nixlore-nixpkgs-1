From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] tests-stdenv-gcc-stageCompare: Fail gracefullyier
Date: Fri, 06 Dec 2024 19:51:27 +0000
Message-ID: <362546.patch.653b3558ee1b@nixpkgs.nixlore.dev>
In-Reply-To: <362546@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546/commits/653b3558ee1b3b409e34cc6c8ff06c084394ed0f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't fail with a missing attribute error, so the error can be handled.
---
 pkgs/test/stdenv/gcc-stageCompare.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/stdenv/gcc-stageCompare.nix b/pkgs/test/stdenv/gcc-stageCompare.nix
index e5c2ed5921b3..c4a0179fb846 100644
--- a/pkgs/test/stdenv/gcc-stageCompare.nix
+++ b/pkgs/test/stdenv/gcc-stageCompare.nix
@@ -14,6 +14,7 @@
 }:
 
 assert stdenv.cc.isGNU;
+
 with pkgs;
 # rebuild gcc using the "final" stdenv
 let gcc-stageCompare = (gcc-unwrapped.override {
@@ -25,7 +26,9 @@ let gcc-stageCompare = (gcc-unwrapped.override {
     }).overrideAttrs(_: {
       NIX_OUTPATH_USED_AS_RANDOM_SEED = stdenv.cc.cc.out;
     });
-in (runCommand "gcc-stageCompare" {} ''
+in
+assert lib.assertMsg (gcc-stageCompare ? checksum) "tests-stdenv-gcc-stageCompare: No `checksum` output in `gcc-stageCompare` see conditional in `gcc/common/checksum.nix`";
+(runCommand "gcc-stageCompare" {} ''
   diff -sr ${pkgs.gcc-unwrapped.checksum}/checksums ${gcc-stageCompare.checksum}/checksums && touch $out
 '').overrideAttrs (a: {
   meta = (a.meta or { }) // { platforms = lib.platforms.linux; };
