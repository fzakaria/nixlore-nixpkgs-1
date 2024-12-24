From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencorsairlink: fix build with GCC 14
Date: Tue, 24 Dec 2024 10:57:46 +0000
Message-ID: <367878.patch.9854b44c20fb@nixpkgs.nixlore.dev>
In-Reply-To: <367878@nixpkgs.nixlore.dev>
References: <367878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367878/commits/9854b44c20fb4513cea66f44aaa8d2018b4b6d01
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/op/opencorsairlink/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/opencorsairlink/package.nix b/pkgs/by-name/op/opencorsairlink/package.nix
index 7df0acba7b86..d4add4a0e6f4 100644
--- a/pkgs/by-name/op/opencorsairlink/package.nix
+++ b/pkgs/by-name/op/opencorsairlink/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
     sha256 = "1nizicl0mc9pslc6065mnrs0fnn8sh7ca8iiw7w9ix57zrhabpld";
   };
 
+  # Fix GCC 14 build.
+  # from incompatible pointer type [-Wincompatible-pointer-types]
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   patches = [
     # Pull upstream fix for -fno-common toolchain
     (fetchpatch {
