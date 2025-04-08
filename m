From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] nixVersions.2_28: 2.28.1pre -> 2.28.1
Date: Tue, 08 Apr 2025 19:29:35 +0000
Message-ID: <397199.patch.32d7e8321181@nixpkgs.nixlore.dev>
In-Reply-To: <397199@nixpkgs.nixlore.dev>
References: <397199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397199/commits/32d7e8321181d1f8a5d54e0d2aec052c119809df
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96877bcad6c6a16e84332b2591b5b4119e206f96)
---
 pkgs/tools/package-management/nix/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 822c97358d0c..8c45d78aeee2 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -244,16 +244,15 @@ lib.makeExtensible (
 
       nix_2_27 = addTests "nix_2_27" self.nixComponents_2_27.nix-everything;
 
-      nixComponents_2_28 = nixDependencies.callPackage ./modular/packages.nix {
-        version = "2.28.1pre";
       nixComponents_2_28 = nixDependencies.callPackage ./modular/packages.nix rec {
+        version = "2.28.1";
         inherit (self.nix_2_24.meta) maintainers;
         otherSplices = generateSplicesForNixComponents "nixComponents_2_28";
         src = fetchFromGitHub {
           owner = "NixOS";
           repo = "nix";
-          rev = "9cdf72beaa77f1e6c0faed44872b83783051f20d";
-          hash = "sha256-0sk7cGOdfUA6/AamSsuURHdILxSyw+s2zl7CDaSsawo=";
+          rev = version;
+          hash = "sha256-R+HAPvD+AjiyRHZP/elkvka33G499EKT8ntyF/EPPRI=";
         };
       };
 
