From: "MayNiklas" <info@niklas-steffen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: withCUDA sets stdenv = gcc11Stdenv
Date: Tue, 14 Nov 2023 18:25:01 +0000
Message-ID: <267501.patch.8c99b6455633@nixpkgs.nixlore.dev>
In-Reply-To: <267501@nixpkgs.nixlore.dev>
References: <267501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267501/commits/8c99b64556336b89c7bde7fabcd9cb4142c28f18
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb085c1fb66e..30cfada14328 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20912,8 +20912,8 @@ with pkgs;
 
   cpp-jwt = callPackage ../development/libraries/cpp-jwt { };
 
-  ctranslate2 = callPackage ../development/libraries/ctranslate2 {
-    stdenv = if pkgs.config.cudaSupport then gcc11Stdenv else stdenv;
+  ctranslate2 = callPackage ../development/libraries/ctranslate2 rec {
+    stdenv = if withCUDA then gcc11Stdenv else pkgs.stdenv;
     withCUDA = pkgs.config.cudaSupport;
     withCuDNN = pkgs.config.cudaSupport;
   };
