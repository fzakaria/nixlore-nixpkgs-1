From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rure: add Haskell bindings to passthru.tests
Date: Tue, 15 Apr 2025 12:22:17 +0000
Message-ID: <398848.patch.16b2b38d5564@nixpkgs.nixlore.dev>
In-Reply-To: <398848@nixpkgs.nixlore.dev>
References: <398848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398848/commits/16b2b38d5564b81ed42b7e3e4478e85ac8ce0a3b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rure/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rure/package.nix b/pkgs/by-name/ru/rure/package.nix
index 58cce26b19ea..c812d587fc76 100644
--- a/pkgs/by-name/ru/rure/package.nix
+++ b/pkgs/by-name/ru/rure/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchCrate,
   fixDarwinDylibNames,
+  haskellPackages,
 }:
 
 let
@@ -36,7 +37,10 @@ rustPlatform.buildRustPackage {
     fixDarwinDylibNames
   ];
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    tests.haskell-bindings = haskellPackages.regex-rure;
+  };
 
   meta = {
     description = "C API for Rust's regular expression library";
