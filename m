From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopify-cli: Build using importNpmLock
Date: Thu, 08 Aug 2024 05:10:52 +0000
Message-ID: <333152.patch.ce9964b42388@nixpkgs.nixlore.dev>
In-Reply-To: <333152@nixpkgs.nixlore.dev>
References: <333152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333152/commits/ce9964b42388b4d21686c385263c578b19cec8bd
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has both a `package.json` & a `package-lock.json` file vendored, meaning we can use `importNpmLock` instead of implicitly using `fetchNpmDeps`. Instead of one gigantic fixed-output derivation `importNpmLock` generates one derivation per dependency.
This is a much more efficient fetching approach, but it can only be done for the handful of packages where we have both `package.json` & `package-lock.json`.
---
 pkgs/by-name/sh/shopify-cli/package.nix | 7 +++++--
 pkgs/by-name/sh/shopify-cli/update.sh   | 2 --
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
index c850d4740b80..2872c01d85a3 100644
--- a/pkgs/by-name/sh/shopify-cli/package.nix
+++ b/pkgs/by-name/sh/shopify-cli/package.nix
@@ -1,4 +1,4 @@
-{ buildNpmPackage, lib, makeWrapper, bundlerEnv, testers, shopify-cli }:
+{ buildNpmPackage, lib, importNpmLock, makeWrapper, bundlerEnv, testers, shopify-cli }:
 let
   version = "3.63.2";
 
@@ -20,8 +20,11 @@ buildNpmPackage {
     ];
   };
 
-  npmDepsHash = "sha256-6CEDcWXZXYHFrT2xpbj5NwMrbDZXH6HclgTGkfKDlJs=";
+  npmDeps = importNpmLock {
+    npmRoot = ./.;
+  };
   dontNpmBuild = true;
+  npmConfigHook = importNpmLock.npmConfigHook;
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/sh/shopify-cli/update.sh b/pkgs/by-name/sh/shopify-cli/update.sh
index db63e4ce1915..880642729912 100755
--- a/pkgs/by-name/sh/shopify-cli/update.sh
+++ b/pkgs/by-name/sh/shopify-cli/update.sh
@@ -24,8 +24,6 @@ sed -i "s|$UPDATE_NIX_OLD_VERSION|$version|g" package.json
 # Update the package-lock.json
 rm -f package-lock.json
 npm i --package-lock-only
-npm_hash=$(prefetch-npm-deps package-lock.json)
-sed -i "s|npmDepsHash = \".*\";|npmDepsHash = \"$npm_hash\";|" package.nix
 
 # Update the Gemfile
 curl -sf "https://raw.githubusercontent.com/Shopify/cli/$version/packages/cli-kit/src/public/node/ruby.ts" > $tmp/ruby.ts
