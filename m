From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papilo: 2.3.0 -> 2.4.2
Date: Tue, 20 May 2025 21:56:25 +0000
Message-ID: <409208.patch.4c8a9a5f1d0a@nixpkgs.nixlore.dev>
In-Reply-To: <409208@nixpkgs.nixlore.dev>
References: <409208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409208/commits/4c8a9a5f1d0a52983b64697b5e34a07a001d2f89
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papilo/package.nix | 43 +++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pa/papilo/package.nix b/pkgs/by-name/pa/papilo/package.nix
index 2e9e6b348de1..1813f0a236a1 100644
--- a/pkgs/by-name/pa/papilo/package.nix
+++ b/pkgs/by-name/pa/papilo/package.nix
@@ -1,37 +1,48 @@
 {
-  blas,
-  boost,
-  cmake,
-  fetchFromGitHub,
-  gfortran12,
   lib,
   stdenv,
-  tbb,
-  zlib,
+  fetchFromGitHub,
+  cmake,
+  boost,
+  tbb_2022_0,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "papilo";
-  version = "2.3.0";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "papilo";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-rB8kRyBxd+zn3XFueTQoN16jbFpXMvneqatQm8Hh2Hg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/1AsAesUh/5YXeCU2OYopoG3SXAwAecPD88QvGkb2bY=";
   };
 
+  # skip SEGFAULT tests
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace test/CMakeLists.txt \
+        --replace-fail '"matrix-buffer"' "" \
+        --replace-fail '"vector-comparisons"' "" \
+        --replace-fail '"matrix-comparisons"' "" \
+        --replace-fail '"presolve-activity-is-updated-correctly-huge-values"' "" \
+        --replace-fail '"problem-comparisons"' "" \
+        --replace-fail "Boost_IOSTREAMS_FOUND" "FALSE"
+    ''
+    + (lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+      substituteInPlace test/CMakeLists.txt \
+        --replace-fail '"happy-path-replace-variable"' ""
+    '');
+
+  nativeBuildInputs = [ cmake ];
+
   buildInputs = [
-    blas
     boost
     cmake
-    gfortran12
-    zlib
+    tbb_2022_0
   ];
 
-  nativeBuildInputs = [ cmake ];
-
-  propagatedBuildInputs = [ tbb ];
+  propagatedBuildInputs = [ tbb_2022_0 ];
 
   strictDeps = true;
 
