From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtapi: 1500.0.12.3 -> 1600.0.11.8
Date: Wed, 15 Jan 2025 21:54:10 +0000
Message-ID: <374147.patch.47ab1050fa9a@nixpkgs.nixlore.dev>
In-Reply-To: <374147@nixpkgs.nixlore.dev>
References: <374147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374147/commits/47ab1050fa9a97fa410f81696677cf353d7ffee3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/tapi/compare/tapi-1500.0.12.3...tapi-1600.0.11.8
---
 .../0002-Pass-fileType-to-writeToStream.patch | 25 -------------------
 pkgs/by-name/li/libtapi/package.nix           | 23 +++++------------
 2 files changed, 6 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/li/libtapi/0002-Pass-fileType-to-writeToStream.patch

diff --git a/pkgs/by-name/li/libtapi/0002-Pass-fileType-to-writeToStream.patch b/pkgs/by-name/li/libtapi/0002-Pass-fileType-to-writeToStream.patch
deleted file mode 100644
index ffcedb0c6f6e..000000000000
--- a/pkgs/by-name/li/libtapi/0002-Pass-fileType-to-writeToStream.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 77ca537cfc61765f2109c626757f2da8de602ce0 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Fri, 5 Apr 2024 23:20:32 -0400
-Subject: [PATCH 2/3] Pass fileType to writeToStream
-
----
- lib/Core/JSONReaderWriter.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tapi/lib/Core/JSONReaderWriter.cpp b/tapi/lib/Core/JSONReaderWriter.cpp
-index c040670..c1be85f 100644
---- a/tapi/lib/Core/JSONReaderWriter.cpp
-+++ b/tapi/lib/Core/JSONReaderWriter.cpp
-@@ -57,7 +57,7 @@ Error JSONWriter::writeFile(raw_ostream &os, const InterfaceFile *file,
-   if (file == nullptr)
-     return errorCodeToError(std::make_error_code(std::errc::invalid_argument));
- 
--  return TextAPIWriter::writeToStream(os, *file, /*Compact=*/false);
-+  return TextAPIWriter::writeToStream(os, *file, fileType, /*Compact=*/false);
- }
- 
- TAPI_NAMESPACE_INTERNAL_END
--- 
-2.42.0
-
diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
index 0e4f3db7611e..34cf750ec962 100644
--- a/pkgs/by-name/li/libtapi/package.nix
+++ b/pkgs/by-name/li/libtapi/package.nix
@@ -18,14 +18,14 @@ let
   # See: https://en.wikipedia.org/wiki/Xcode#Toolchain_versions
   # Note: Can’t use a sparse checkout because the Darwin stdenv bootstrap can’t depend on fetchgit.
   appleLlvm = {
-    version = "15.0.0"; # As reported by upstream’s `tapi --version`.
-    rev = "2b5ff47e44b059c03de5779479d01a133ab4d581"; # Per the TAPI repo.
-    hash = "sha256-X37zBbpSEWmqtdTXsd1t++gp+0ggA8YtB73fGKNaiR0=";
+    version = "16.0.0"; # As reported by upstream’s `tapi --version`.
+    rev = "3602748d4ec9947f0d1493511a8c34410909506e"; # Per the TAPI repo.
+    hash = "sha256-7o/JY/tcu4AeXCa7xhfjbuuV3/Cbf89AdoZOKrciJk0=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtapi";
-  version = "1500.0.12.3";
+  version = "1600.0.11.8";
 
   outputs = [
     "out"
@@ -38,8 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
       name = "tapi-src";
       owner = "apple-oss-distributions";
       repo = "tapi";
-      rev = "tapi-${finalAttrs.version}";
-      hash = "sha256-YeaA2OeSY1fXYJHPJJ0TrVC1brspSvutBtPMPGX6Y1o=";
+      tag = "tapi-${finalAttrs.version}";
+      hash = "sha256-87AQZrCmZHv3lbfUnw0j17H4cP+GN5g0D6zhdT4P56Y=";
     })
     # libtapi can’t avoid pulling the whole repo even though it needs only a couple of folders because
     # `fetchgit` can’t be used in the Darwin bootstrap.
@@ -56,14 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     # when the linker supports it.
     # Note: This can be dropped once the bootstrap tools are updated after the ld64 update.
     ./0001-Check-for-no_exported_symbols-linker-support.patch
-    # The recommended upstream revision of Apple’s LLVM fork needs this patch, or
-    # `tapi stubify` will crash when generating stubs.
-    (fetchpatch {
-      url = "https://github.com/apple/llvm-project/commit/455bf3d1ccd6a52df5e38103532c1b8f49924edc.patch";
-      hash = "sha256-ujZcfdAls20JPIvjvO2Xv8st8cNTY/XTEQusICKBKSA";
-    })
-    # Updates `JSONReaderWriter` to work with the API change in the above patch.
-    ./0002-Pass-fileType-to-writeToStream.patch
     # Fix build on Linux. GCC is more picky than clang about the field order.
     ./0003-Match-designator-order-with-declaration-order.patch
   ];
@@ -93,9 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
             --replace-fail "DESTINATION $dir" "DESTINATION \''${$cmakevar}"
         done
       done
-      # Doesn’t seem to exist publically.
-      substituteInPlace tapi/test/CMakeLists.txt \
-        --replace-fail tapi-configs ""
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       # Remove Darwin-specific versioning flags.
