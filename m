From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] shopify-cli: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:28:52 +0000
Message-ID: <601265.patch.e69e56ff141a@nixpkgs.nixlore.dev>
In-Reply-To: <601265@nixpkgs.nixlore.dev>
References: <601265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601265/commits/e69e56ff141a9a87a151a35e2837e8d95d7007c9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shopify-cli/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
index 765a1bbdcbd1..184d1610d316 100644
--- a/pkgs/by-name/sh/shopify-cli/package.nix
+++ b/pkgs/by-name/sh/shopify-cli/package.nix
@@ -5,6 +5,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm_10,
+  bashNonInteractive,
   faketty,
   nodejs-slim_26,
   versionCheckHook,
@@ -35,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-F1xFVJtJM+UltOJO/6GT2bn4DUquEBTyjMc3flkxgc8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     faketty
     nodejs-slim
@@ -43,6 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of node_modules/.bin shims and scripts
+  ];
+
   # workaround for https://github.com/nrwl/nx/issues/22445
   buildPhase = ''
     runHook preBuild
