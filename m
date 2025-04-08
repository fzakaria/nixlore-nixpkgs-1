From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] nixVersions: use tags instead of commits
Date: Tue, 08 Apr 2025 19:29:34 +0000
Message-ID: <397199.patch.41b9dd61ee76@nixpkgs.nixlore.dev>
In-Reply-To: <397199@nixpkgs.nixlore.dev>
References: <397199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397199/commits/41b9dd61ee76599506e37412c4c1e38ac7610ecf
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ddb083f2eea920323f42da8493221640210db37)
---
 pkgs/tools/package-management/nix/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6e05ef2fe20b..822c97358d0c 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -214,14 +214,14 @@ lib.makeExtensible (
         self_attribute_name = "nix_2_25";
       };
 
-      nixComponents_2_26 = nixDependencies.callPackage ./modular/packages.nix {
+      nixComponents_2_26 = nixDependencies.callPackage ./modular/packages.nix rec {
         version = "2.26.3";
         inherit (self.nix_2_24.meta) maintainers;
         otherSplices = generateSplicesForNixComponents "nixComponents_2_26";
         src = fetchFromGitHub {
           owner = "NixOS";
           repo = "nix";
-          rev = "42fc03dd1f12df2d9152303f3fb8bf22b746462c";
+          tag = version;
           hash = "sha256-5ZV8YqU8mfFmoAMiUEuBqNwk0T3vUR//x1D12BiYCeY=";
         };
       };
@@ -230,14 +230,14 @@ lib.makeExtensible (
       # depend on the components they need in `nixComponents_2_26`.
       nix_2_26 = addTests "nix_2_26" self.nixComponents_2_26.nix-everything;
 
-      nixComponents_2_27 = nixDependencies.callPackage ./modular/packages.nix {
+      nixComponents_2_27 = nixDependencies.callPackage ./modular/packages.nix rec {
         version = "2.27.1";
         inherit (self.nix_2_24.meta) maintainers;
         otherSplices = generateSplicesForNixComponents "nixComponents_2_27";
         src = fetchFromGitHub {
           owner = "NixOS";
           repo = "nix";
-          rev = "9cb662df7442a1e2c4600fb8ecb2ad613ebc5a95";
+          tag = version;
           hash = "sha256-rBPulEBpn4IiqkPsetuh7BRzT2iGCzZYnogTAsbrvhU=";
         };
       };
@@ -246,6 +246,7 @@ lib.makeExtensible (
 
       nixComponents_2_28 = nixDependencies.callPackage ./modular/packages.nix {
         version = "2.28.1pre";
+      nixComponents_2_28 = nixDependencies.callPackage ./modular/packages.nix rec {
         inherit (self.nix_2_24.meta) maintainers;
         otherSplices = generateSplicesForNixComponents "nixComponents_2_28";
         src = fetchFromGitHub {
