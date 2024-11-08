From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagefind: 1.1.1 -> 1.2.0
Date: Fri, 08 Nov 2024 09:44:29 +0000
Message-ID: <354442.patch.36d73142c062@nixpkgs.nixlore.dev>
In-Reply-To: <354442@nixpkgs.nixlore.dev>
References: <354442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354442/commits/36d73142c0625683ee950d87cd8bcadc04c45fe0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/CloudCannon/pagefind/releases/tag/v1.2.0
Diff: https://github.com/cloudcannon/pagefind/compare/refs/tags/v1.1.1...v1.2.0
---
 pkgs/applications/misc/pagefind/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
index 8caf7c0fbe17..9bdeb864ca95 100644
--- a/pkgs/applications/misc/pagefind/default.nix
+++ b/pkgs/applications/misc/pagefind/default.nix
@@ -16,6 +16,8 @@
   wasm-pack,
 }:
 
+# TODO: package python bindings
+
 let
 
   wasm-bindgen-92 = wasm-bindgen-cli.override {
@@ -36,16 +38,16 @@ in
 
 rustPlatform.buildRustPackage rec {
   pname = "pagefind";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "cloudcannon";
     repo = "pagefind";
     rev = "refs/tags/v${version}";
-    hash = "sha256-4NfosDp5Wwz2lnqaFNcaIbWpjWiaQ4WCL6TcKEkfPck=";
+    hash = "sha256-OKZYy+Mm9xOEBBD/tI2GwP2+Myt5aELosRP8Tbi5bqY=";
   };
 
-  cargoHash = "sha256-hnT9w3j8/YuN00x0LBPr75BKGWSnIYUNFTWIgtghJP4";
+  cargoHash = "sha256-k50RyGuS66r+wWIij7yOOSlDxXYY1y+lTJgCkMREllc=";
 
   env.npmDeps_web_js = fetchNpmDeps {
     name = "npm-deps-web-js";
