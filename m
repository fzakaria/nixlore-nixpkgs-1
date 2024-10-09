From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] overrideLibcxx: avoid overriding a stdenv with the same libc++ version
Date: Wed, 09 Oct 2024 02:15:18 +0000
Message-ID: <347388.patch.7eb55e309afd@nixpkgs.nixlore.dev>
In-Reply-To: <347388@nixpkgs.nixlore.dev>
References: <347388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347388/commits/7eb55e309afd2923297debc3c5c3f174bc8f3335
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index e526a7a44bac..864056bc5171 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -75,8 +75,15 @@ rec {
         ln -s '${lib.getDev llvmLibcxx}/include' "$dev/include"
       '';
     in
+    # Return the stdenv libc++ in case it’s the same version as the LLVM version. This can happen on Darwin
+    # when `overrideLibcxx` is used with an LLVM stdenv version that matches the default LLVM version.
+    if stdenvLibcxxVersion == llvmLibcxxVersion then
+      overrideCC stdenv (stdenv.cc.override {
+        libcxx = stdenvLibcxx;
+        extraPackages = [ pkgs.buildPackages.targetPackages.llvmPackages.compiler-rt ];
+      })
     # Check the version for the stdenv’s libc++ version to avoid trying to override it multiple times.
-    if lib.hasPrefix stdenvLibcxxVersion llvmLibcxxVersion then
+    else if lib.hasPrefix stdenvLibcxxVersion llvmLibcxxVersion then
       stdenv
     else
       overrideCC stdenv (stdenv.cc.override {
