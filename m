From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgrest: 12.2.12 -> 13.0.0
Date: Fri, 09 May 2025 07:03:41 +0000
Message-ID: <405494.patch.898ee8643750@nixpkgs.nixlore.dev>
In-Reply-To: <405494@nixpkgs.nixlore.dev>
References: <405494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405494/commits/898ee8643750b5671d2b907907b8f28aa76f5961
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/PostgREST/postgrest/releases/tag/v13.0.0
---
 .../haskell-modules/configuration-common.nix    | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e2921431a7d0..1c64baf583d9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2744,31 +2744,26 @@ self: super:
       [
         # 2023-12-20: New version needs extra dependencies
         (addBuildDepends [
+          self.cache
           self.extra
           self.fuzzyset_0_2_4
-          self.cache
-          self.timeit
+          self.jose-jwt
+          self.neat-interpolation
           self.prometheus-client
+          self.timeit
         ])
         # 2022-12-02: Too strict bounds.
         doJailbreak
         # 2022-12-02: Hackage release lags behind actual releases: https://github.com/PostgREST/postgrest/issues/2275
         (overrideSrc rec {
-          version = "12.2.12";
+          version = "13.0.0";
           src = pkgs.fetchFromGitHub {
             owner = "PostgREST";
             repo = "postgrest";
             rev = "v${version}";
-            hash = "sha256-A/3JQc9h/FKX+xZvOVMwhXsKxdkRS783I/1EiZ3e73Y=";
+            hash = "sha256-j+WlY7D3hkPHIjiyCFenC5trF31L05gEPptCwOVil6U=";
           };
         })
-        # 2024-11-03: Fixes build on aarch64-darwin. Can be removed after updating to 13+.
-        (appendPatches [
-          (fetchpatch {
-            url = "https://github.com/PostgREST/postgrest/commit/c045b261c4f7d2c2514e858120950be6b3ddfba8.patch";
-            hash = "sha256-6SeteL5sb+/K1y3f9XL7yNzXDdD1KQp91RNP4kutSLE=";
-          })
-        ])
       ];
 
   # Too strict bounds on hspec < 2.11
