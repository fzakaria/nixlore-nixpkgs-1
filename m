From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcat: use system zlib, fix darwin build
Date: Fri, 14 Feb 2025 11:30:04 +0000
Message-ID: <382013.patch.7d4f75ca88fe@nixpkgs.nixlore.dev>
In-Reply-To: <382013@nixpkgs.nixlore.dev>
References: <382013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382013/commits/7d4f75ca88feccc23fd827bff4e875ade695e995
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/hashcat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
index 03e99733500b..d3eda42db806 100644
--- a/pkgs/tools/security/hashcat/default.nix
+++ b/pkgs/tools/security/hashcat/default.nix
@@ -7,9 +7,11 @@
   cudaSupport ? config.cudaSupport,
   fetchurl,
   makeWrapper,
+  minizip,
   opencl-headers,
   ocl-icd,
   xxHash,
+  zlib,
   Foundation,
   IOKit,
   Metal,
@@ -46,8 +48,10 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
+      minizip
       opencl-headers
       xxHash
+      zlib
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       Foundation
@@ -64,6 +68,7 @@ stdenv.mkDerivation rec {
       "VERSION_TAG=${version}"
       "USE_SYSTEM_OPENCL=1"
       "USE_SYSTEM_XXHASH=1"
+      "USE_SYSTEM_ZLIB=1"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform == stdenv.buildPlatform) [
       "IS_APPLE_SILICON='${if stdenv.hostPlatform.isAarch64 then "1" else "0"}'"
