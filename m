From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.apple_sdk_11_0.llvmPackages_*.stdenv: use top-level libc++
Date: Fri, 03 Nov 2023 17:39:04 +0000
Message-ID: <265284.patch.898f8a444928@nixpkgs.nixlore.dev>
In-Reply-To: <265284@nixpkgs.nixlore.dev>
References: <265284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265284/commits/898f8a444928079897f9623a146a44ed11e28158
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk-11.0/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index fe0d0ca63ea9..a47252406692 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -1,5 +1,5 @@
 { stdenvNoCC, fetchurl, newScope, lib, pkgs
-, stdenv, overrideCC
+, stdenv, overrideCC, overrideLibcxx
 , xar, cpio, python3, pbzx }:
 
 let
@@ -75,7 +75,7 @@ let
     (v: {
       name = "llvmPackages_${v}";
       value = pkgs."llvmPackages_${v}" // {
-        stdenv = mkStdenv pkgs."llvmPackages_${v}".stdenv;
+        stdenv = overrideLibcxx (mkStdenv pkgs."llvmPackages_${v}".stdenv);
         clang = mkCc pkgs."llvmPackages_${v}".clang;
       };
     })
