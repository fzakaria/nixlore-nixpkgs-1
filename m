From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/top-level/variants.nix: use toolchain attrs
Date: Fri, 13 Dec 2024 23:58:30 +0000
Message-ID: <365057.patch.8f6e97123d39@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057/commits/8f6e97123d39aa00f5419d66b519f3bc02974f8b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/variants.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index fb4890910cdf..065d8d489d3e 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -21,6 +21,9 @@ let
         abi = lib.systems.parse.abis.llvm;
       }
     );
+
+  toolchainAttrs = lib.attrNames (builtins.removeAttrs lib.systems.toolchain [ "chooseComponent" ]);
+  hostPlatform = builtins.removeAttrs stdenv.hostPlatform toolchainAttrs;
 in
 self: super: {
   pkgsLLVM = nixpkgsFun {
@@ -33,7 +36,7 @@ self: super: {
     # Bootstrap a cross stdenv using the LLVM toolchain.
     # This is currently not possible when compiling natively,
     # so we don't need to check hostPlatform != buildPlatform.
-    crossSystem = stdenv.hostPlatform // {
+    crossSystem = hostPlatform // {
       useLLVM = true;
       linker = "lld";
     };
@@ -49,7 +52,7 @@ self: super: {
     # Bootstrap a cross stdenv using the Aro C compiler.
     # This is currently not possible when compiling natively,
     # so we don't need to check hostPlatform != buildPlatform.
-    crossSystem = stdenv.hostPlatform // {
+    crossSystem = hostPlatform // {
       useArocc = true;
       linker = "lld";
     };
@@ -65,7 +68,7 @@ self: super: {
     # Bootstrap a cross stdenv using the Zig toolchain.
     # This is currently not possible when compiling natively,
     # so we don't need to check hostPlatform != buildPlatform.
-    crossSystem = stdenv.hostPlatform // {
+    crossSystem = hostPlatform // {
       useZig = true;
       linker = "lld";
     };
