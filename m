From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] mesonlsp: fix aarch64-darwin build, mark as broken on x86_64-darwin
Date: Thu, 03 Oct 2024 01:21:23 +0000
Message-ID: <346040.patch.52272d551f3a@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/52272d551f3a61a4c9dff2e1af178b987398e555
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mesonlsp/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
index 494624b142f6..bd8c30791060 100644
--- a/pkgs/by-name/me/mesonlsp/package.nix
+++ b/pkgs/by-name/me/mesonlsp/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  llvmPackages_19,
   fetchFromGitHub,
 
   gtest,
@@ -23,7 +24,10 @@
   testers,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  stdenv' = if stdenv.hostPlatform.isDarwin then llvmPackages_19.stdenv else stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
   pname = "mesonlsp";
   version = "4.3.7";
 
@@ -163,5 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "mesonlsp";
     maintainers = with maintainers; [ paveloom ];
     platforms = platforms.unix;
+    # ../src/liblog/log.cpp:41:7: error: call to 'format' is ambiguous
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 })
