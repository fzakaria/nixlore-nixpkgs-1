From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kernel: move declaration of `useZstd` in parent scope
Date: Sun, 07 Apr 2024 08:20:21 +0000
Message-ID: <302291.patch.0b3abad68022@nixpkgs.nixlore.dev>
In-Reply-To: <302291@nixpkgs.nixlore.dev>
References: <302291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302291/commits/0b3abad68022e45e5ea594105deb6c80a4a361b3
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done so that configuration options not in the `misc` set can
also depend on the compression algorithm (ZSTD/XZ) that is selected/used.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 7e47a07f9604..01a932823948 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -32,7 +32,11 @@ let
           (stdenv.hostPlatform.isPower && stdenv.hostPlatform.is64bit) ||
           (stdenv.hostPlatform.isMips && stdenv.hostPlatform.is64bit));
 
-  options = {
+  options = let
+    # Use zstd for kernel compression if 64-bit and newer than 5.9, otherwise xz.
+    # i686 issues: https://github.com/NixOS/nixpkgs/pull/117961#issuecomment-812106375
+    useZstd = stdenv.buildPlatform.is64bit && versionAtLeast version "5.9";
+  in {
 
     debug = {
       # Necessary for BTF
@@ -916,11 +920,7 @@ let
       MEM_SOFT_DIRTY = mkIf (!stdenv.isx86_32) yes;
     };
 
-    misc = let
-      # Use zstd for kernel compression if 64-bit and newer than 5.9, otherwise xz.
-      # i686 issues: https://github.com/NixOS/nixpkgs/pull/117961#issuecomment-812106375
-      useZstd = stdenv.buildPlatform.is64bit && versionAtLeast version "5.9";
-    in {
+    misc = {
       KERNEL_XZ            = mkIf (!useZstd) yes;
       KERNEL_ZSTD          = mkIf useZstd yes;
 
