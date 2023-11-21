From: "MayNiklas" <info@niklas-steffen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: withCUDA sets stdenv = gcc11Stdenv
Date: Tue, 21 Nov 2023 21:25:00 +0000
Message-ID: <269057.patch.b81011b1e2db@nixpkgs.nixlore.dev>
In-Reply-To: <269057@nixpkgs.nixlore.dev>
References: <269057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269057/commits/b81011b1e2db09494d88ef8359f49d9a9349dedc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c99b64556336b89c7bde7fabcd9cb4142c28f18)
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee9d7f53423e..e13eb7086edf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20923,8 +20923,8 @@ with pkgs;
 
   cpp-jwt = callPackage ../development/libraries/cpp-jwt { };
 
-  ctranslate2 = callPackage ../development/libraries/ctranslate2 {
-    stdenv = if pkgs.config.cudaSupport then gcc11Stdenv else stdenv;
+  ctranslate2 = callPackage ../development/libraries/ctranslate2 rec {
+    stdenv = if withCUDA then gcc11Stdenv else pkgs.stdenv;
     withCUDA = pkgs.config.cudaSupport;
     withCuDNN = pkgs.config.cudaSupport;
   };
