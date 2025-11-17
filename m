From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegli: init at 0-unstable-2025-02-11
Date: Mon, 17 Nov 2025 12:47:44 +0000
Message-ID: <413118.r3472502954@nixpkgs.nixlore.dev>
In-Reply-To: <413118@nixpkgs.nixlore.dev>
References: <413118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413118#pullrequestreview-3472502954
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Please rebase the PR and apply the following patch:

```diff
diff --git i/pkgs/by-name/jp/jpegli/package.nix w/pkgs/by-name/jp/jpegli/package.nix
index c8ed3e99cca3..853febe696a5 100644
--- i/pkgs/by-name/jp/jpegli/package.nix
+++ w/pkgs/by-name/jp/jpegli/package.nix
@@ -14,7 +14,7 @@
   ninja,
   openexr,
   pkg-config,
-  python3,
+  python3Minimal,
   unstableGitUpdater,
 }:
 stdenv.mkDerivation {
@@ -34,18 +34,20 @@ stdenv.mkDerivation {
     "man"
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     asciidoc
     cmake
-    gtest
     ninja
     pkg-config
-    python3
+    python3Minimal
   ];
 
   buildInputs = [
     brotli
     giflib
+    gtest
     lcms2
     libhwy
     libjpeg
@@ -54,17 +56,17 @@ stdenv.mkDerivation {
   ];
 
   cmakeFlags = [
-    "-DJPEGXL_ENABLE_JPEGLI_LIBJPEG=No"
-    "-DJPEGXL_BUNDLE_LIBPNG=No"
-    "-DJPEGXL_FORCE_SYSTEM_BROTLI=Yes"
-    "-DJPEGXL_FORCE_SYSTEM_GTEST=Yes"
-    "-DJPEGXL_FORCE_SYSTEM_LCMS2=Yes"
-    "-DJPEGXL_FORCE_SYSTEM_HWY=Yes"
+    (lib.cmakeBool "JPEGXL_ENABLE_JPEGLI_LIBJPEG" false)
+    (lib.cmakeBool "JPEGXL_BUNDLE_LIBPNG" false)
+    (lib.cmakeBool "JPEGXL_FORCE_SYSTEM_BROTLI" true)
+    (lib.cmakeBool "JPEGXL_FORCE_SYSTEM_GTEST" true)
+    (lib.cmakeBool "JPEGXL_FORCE_SYSTEM_LCMS2" true)
+    (lib.cmakeBool "JPEGXL_FORCE_SYSTEM_HWY" true)
     # Enable hardware-dependent optimizations
-    "-DJPEGXL_ENABLE_SIZELESS_VECTORS=Yes"
-    "-DJPEGXL_ENABLE_AVX512=Yes"
-    "-DJPEGXL_ENABLE_AVX512_SPR=Yes"
-    "-DJPEGXL_ENABLE_AVX512_ZEN4=Yes"
+    (lib.cmakeBool "JPEGXL_ENABLE_SIZELESS_VECTORS" true)
+    (lib.cmakeBool "JPEGXL_ENABLE_AVX512" true)
+    (lib.cmakeBool "JPEGXL_ENABLE_AVX512_SPR" true)
+    (lib.cmakeBool "JPEGXL_ENABLE_AVX512_ZEN4" true)
   ];
 
   doCheck = true;
```

Reviewed-by: drupol <drupol@users.noreply.github.com>
