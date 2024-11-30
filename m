From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] fizz: reorder attributes
Date: Sat, 30 Nov 2024 14:18:45 +0000
Message-ID: <360437.patch.3885093ab4a6@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/3885093ab4a6ff7aa7d00130e19afa1e0b50ba11
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d68470e96bd21abbd8f28c3cba770c19f643ecb5)
(cherry picked from commit bf7ecfd7947f15d3e517aec3bc61b3b1a760dd96)
---
 pkgs/by-name/fi/fizz/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 2ff4f7ed2de5..05705dfeb234 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -31,15 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeDir = "../fizz";
-
-  cmakeFlags = [
-    "-Wno-dev"
-    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
-  ];
-
-  NIX_LDFLAGS = "-lz";
-
   buildInputs =
     [
       double-conversion
@@ -58,10 +49,21 @@ stdenv.mkDerivation (finalAttrs: {
       (darwinMinVersionHook "11.0")
     ];
 
-  doCheck = true;
   checkInputs = [
     gtest
   ];
+
+  cmakeDir = "../fizz";
+
+  cmakeFlags = [
+    "-Wno-dev"
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  NIX_LDFLAGS = "-lz";
+
+  doCheck = true;
+
   preCheck =
     let
       disabledTests = [
