From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] himalaya: fix useFetchCargoVendor
Date: Mon, 03 Feb 2025 15:42:24 +0000
Message-ID: <379120.patch.294979c38bc0@nixpkgs.nixlore.dev>
In-Reply-To: <379120@nixpkgs.nixlore.dev>
References: <379120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379120/commits/294979c38bc02810dcecfc49030ca16f05fcdaf1
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script I ran to bulk migrate packages didn't account for cargoHash
being in a let, so here it just introduced an unused
useFetchCargoVendor binding rather than passing it to
buildRustPackage.

Fixes: 63bff8c132d1 ("treewide: migrate to fetchCargoVendor, batch 1")
---
 pkgs/by-name/hi/himalaya/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
index 1368b9da32d6..6badfc8ccfb4 100644
--- a/pkgs/by-name/hi/himalaya/package.nix
+++ b/pkgs/by-name/hi/himalaya/package.nix
@@ -19,8 +19,7 @@
 let
   version = "1.1.0";
   hash = "sha256-gdrhzyhxRHZkALB3SG/aWOdA5iMYkel3Cjk5VBy3E4M=";
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-1KtS/lzVUEDiDCo3b8RFDYeTMsbHk2tIdniFZfoTxYk=";
+  cargoHash = "sha256-ulqMjpW3UI509vs3jVHXAEQUhxU/f/hN8XiIo8UBRq8=";
 
   noDefaultFeatures = lib.warnIf
     (args ? buildNoDefaultFeatures)
@@ -45,6 +44,8 @@ rustPlatform.buildRustPackage {
     rev = "v${version}";
   };
 
+  useFetchCargoVendor = true;
+
   buildNoDefaultFeatures = noDefaultFeatures;
   buildFeatures = features;
 
