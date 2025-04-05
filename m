From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] attic-client: Use Nix 2.24 for now
Date: Sat, 05 Apr 2025 22:41:30 +0000
Message-ID: <396442.patch.a5ff1199c767@nixpkgs.nixlore.dev>
In-Reply-To: <396442@nixpkgs.nixlore.dev>
References: <396442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396442/commits/a5ff1199c767ba1c2c3845d94799d84d0b4f96ab
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI https://github.com/zhaofengli/attic/pull/234 Gets on 2.28
---
 pkgs/by-name/at/attic-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index f0ddc302125c..5e8c267dbf2d 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  nixForLinking,
+  nixVersions,
   nixosTests,
   boost,
   pkg-config,
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage {
 
   buildInputs =
     [
-      nixForLinking
+      nixVersions.nix_2_24
       boost
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin (
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage {
   useFetchCargoVendor = true;
 
   ATTIC_DISTRIBUTOR = "nixpkgs";
-  NIX_INCLUDE_PATH = "${lib.getDev nixForLinking}/include";
+  NIX_INCLUDE_PATH = "${lib.getDev nixVersions.nix_2_24}/include";
 
   # Attic interacts with Nix directly and its tests require trusted-user access
   # to nix-daemon to import NARs, which is not possible in the build sandbox.
