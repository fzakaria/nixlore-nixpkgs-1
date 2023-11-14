From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp_202308: drop unnecessary patch
Date: Tue, 14 Nov 2023 00:13:36 +0000
Message-ID: <267331.patch.16b92feec9a2@nixpkgs.nixlore.dev>
In-Reply-To: <267331@nixpkgs.nixlore.dev>
References: <267331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267331/commits/16b92feec9a227fab1c07cc592c61a3b432274f9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abseill-cpp 202308 does not link the absolute path to CoreFoundation, so
the patch is not needed.
---
 pkgs/development/libraries/abseil-cpp/202308.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/abseil-cpp/202308.nix b/pkgs/development/libraries/abseil-cpp/202308.nix
index 78651024ab5d..7ec0ac8a775f 100644
--- a/pkgs/development/libraries/abseil-cpp/202308.nix
+++ b/pkgs/development/libraries/abseil-cpp/202308.nix
@@ -18,12 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-uNGrTNg5G5xFGtc+BSWE389x0tQ/KxJQLHfebNWas/k=";
   };
 
-  patches = lib.optionals stdenv.isDarwin [
-    # Don’t propagate the path to CoreFoundation. Otherwise, it’s impossible to build packages
-    # that require a different SDK other than the default one.
-    ./cmake-core-foundation.patch
-  ];
-
   cmakeFlags = [
     "-DABSL_BUILD_TEST_HELPERS=ON"
     "-DABSL_USE_EXTERNAL_GOOGLETEST=ON"
