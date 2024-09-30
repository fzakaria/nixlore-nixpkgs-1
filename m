From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesonlsp: fix aarch64-darwin build, mark as broken on x86_64-darwin
Date: Mon, 30 Sep 2024 02:30:01 +0000
Message-ID: <345407.patch.02871d95ebeb@nixpkgs.nixlore.dev>
In-Reply-To: <345407@nixpkgs.nixlore.dev>
References: <345407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345407/commits/02871d95ebeb1ad52f68a69dc86d1736aab1fb21
X-GitHub-Login: r-ryantm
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
