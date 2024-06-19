From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] re2: apply nixfmt and sort inputs
Date: Wed, 19 Jun 2024 08:51:19 +0000
Message-ID: <320970.patch.fe4760b753a8@nixpkgs.nixlore.dev>
In-Reply-To: <320970@nixpkgs.nixlore.dev>
References: <320970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320970/commits/fe4760b753a8cbaf05fb2c0567d1b8be75a6b8eb
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/re2/default.nix | 54 ++++++++++++++--------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
index 910a0a0f1921..09d2f7539f15 100644
--- a/pkgs/development/libraries/re2/default.nix
+++ b/pkgs/development/libraries/re2/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, ninja
-, gtest
-, gbenchmark
-, abseil-cpp
-, icu
-, chromium
-, grpc
-, mercurial
-, python3Packages
-, haskellPackages
+{
+  abseil-cpp,
+  chromium,
+  cmake,
+  fetchFromGitHub,
+  gbenchmark,
+  grpc,
+  gtest,
+  haskellPackages,
+  icu,
+  lib,
+  mercurial,
+  ninja,
+  python3Packages,
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,13 +26,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-iQETsjdIFcYM5I/W8ytvV3z/4va6TaZ/+KkSjb8CtF0=";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
-  nativeBuildInputs = [ cmake ninja ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
 
-  buildInputs = lib.optionals finalAttrs.doCheck [ gtest gbenchmark ];
+  buildInputs = lib.optionals finalAttrs.doCheck [
+    gbenchmark
+    gtest
+  ];
 
-  propagatedBuildInputs = [ abseil-cpp icu ];
+  propagatedBuildInputs = [
+    abseil-cpp
+    icu
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "RE2_BUILD_TESTING" finalAttrs.doCheck)
@@ -55,7 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.bsd3;
     homepage = "https://github.com/google/re2";
-    maintainers = with maintainers; [ azahi networkexception ];
+    maintainers = with maintainers; [
+      azahi
+      networkexception
+    ];
     platforms = platforms.all;
   };
 })
