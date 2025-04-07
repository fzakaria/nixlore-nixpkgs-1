From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixVersions.2_28: 2.28.1pre -> 2.28.1
Date: Mon, 07 Apr 2025 08:44:53 +0000
Message-ID: <396773.patch.96877bcad6c6@nixpkgs.nixlore.dev>
In-Reply-To: <396773@nixpkgs.nixlore.dev>
References: <396773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396773/commits/96877bcad6c6a16e84332b2591b5b4119e206f96
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index c189eac1b03a..b85d0b605f36 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -197,16 +197,15 @@ lib.makeExtensible (
 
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
 
