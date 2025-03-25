From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcevcdec: clean up buildInputs
Date: Tue, 25 Mar 2025 19:55:21 +0000
Message-ID: <393184.patch.1d9230376288@nixpkgs.nixlore.dev>
In-Reply-To: <393184@nixpkgs.nixlore.dev>
References: <393184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393184/commits/1d9230376288b5c2fd6e67a7cb5da119732ff2a9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcevcdec/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index 170ac7a22274..bf6d52bf6b75 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -1,15 +1,12 @@
 {
   cmake,
   fetchFromGitHub,
-  fmt,
   git,
   gitUpdater,
-  gtest,
   lib,
+  nlohmann_json,
   pkg-config,
   python3,
-  range-v3,
-  rapidjson,
   stdenv,
   testers,
 }:
@@ -57,21 +54,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    python3
     git
     pkg-config
+    python3
   ];
 
   buildInputs = [
-    rapidjson
-    fmt
-    range-v3
+    nlohmann_json
   ];
 
   cmakeFlags = [
     (lib.cmakeFeature "VN_SDK_FFMPEG_LIBS_PACKAGE" "")
     (lib.cmakeBool "VN_SDK_UNIT_TESTS" false)
     (lib.cmakeBool "VN_SDK_SAMPLE_SOURCE" false)
+    (lib.cmakeBool "VN_SDK_JSON_CONFIG" true)
     (lib.cmakeBool "VN_CORE_AVX2" stdenv.hostPlatform.avx2Support)
     # Requires avx for checking on runtime
     (lib.cmakeBool "VN_CORE_SSE" stdenv.hostPlatform.avxSupport)
