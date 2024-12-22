From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chez: pin to clang-17 on x64 darwin
Date: Sun, 22 Dec 2024 05:35:55 +0000
Message-ID: <367294.patch.bb0565f35081@nixpkgs.nixlore.dev>
In-Reply-To: <367294@nixpkgs.nixlore.dev>
References: <367294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367294/commits/bb0565f350814ed5477894e772394f4af09c8037
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`https://github.com/cisco/ChezScheme/issues/896`

build fails with an invalid memory reference on clang 18 & 19
---
 pkgs/by-name/ch/chez/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chez/package.nix b/pkgs/by-name/ch/chez/package.nix
index 7e76fb762934..52ac003255ed 100644
--- a/pkgs/by-name/ch/chez/package.nix
+++ b/pkgs/by-name/ch/chez/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  llvmPackages_17,
   fetchurl,
   coreutils,
   cctools,
@@ -10,8 +11,17 @@
   libX11,
   libuuid,
   testers,
-}:
+}@args:
 
+let
+  # x64 darwin fails with invalid memory reference with clang-18 & 19.
+  # https://github.com/cisco/ChezScheme/issues/896
+  stdenv =
+    if args.stdenv.hostPlatform.isDarwin && args.stdenv.hostPlatform.isx86_64 then
+      llvmPackages_17.stdenv
+    else
+      args.stdenv;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "chez-scheme";
   version = "10.1.0";
