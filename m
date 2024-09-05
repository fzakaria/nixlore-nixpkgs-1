From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: fix cross-compiling to armv7
Date: Thu, 05 Sep 2024 15:01:29 +0000
Message-ID: <339822.patch.61cfeab4dda7@nixpkgs.nixlore.dev>
In-Reply-To: <339822@nixpkgs.nixlore.dev>
References: <339822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339822/commits/61cfeab4dda7703ae972db2269acde35b238582a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the cmake calls in `preConfigure` require setting the correct
cross-compilation flags, so appending these after those calls do not
end up working.
---
 pkgs/development/libraries/x265/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index 9f3f97b1bc57..8e16ca72e003 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -79,6 +79,9 @@ stdenv.mkDerivation rec {
     "-DEXPORT_C_API=OFF"
   ] ++ lib.optionals stdenv.hostPlatform.isPower [
     "-DENABLE_ALTIVEC=OFF" # https://bitbucket.org/multicoreware/x265_git/issues/320/fail-to-build-on-power8-le
+  ] ++ lib.optionals isCross [
+    (mkFlag stdenv.hostPlatform.isAarch32 "CROSS_COMPILE_ARM")
+    (mkFlag stdenv.hostPlatform.isAarch64 "CROSS_COMPILE_ARM64")
   ];
 
   preConfigure = lib.optionalString multibitdepthSupport ''
@@ -99,11 +102,6 @@ stdenv.mkDerivation rec {
       ${mkFlag cliSupport "ENABLE_CLI"}
       ${mkFlag unittestsSupport "ENABLE_TESTS"}
     )
-  '' + lib.optionalString isCross ''
-    cmakeFlagsArray+=(
-      ${mkFlag (stdenv.hostPlatform.isAarch32) "CROSS_COMPILE_ARM"}
-      ${mkFlag (stdenv.hostPlatform.isAarch64) "CROSS_COMPILE_ARM64"}
-    )
   '';
 
   # Builds 10bits and 12bits static libs on the side if multi bit-depth is wanted
