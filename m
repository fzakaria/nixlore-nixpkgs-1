From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stylelint-lsp: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:59:15 +0000
Message-ID: <601294.patch.3a76e3129fd0@nixpkgs.nixlore.dev>
In-Reply-To: <601294@nixpkgs.nixlore.dev>
References: <601294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601294/commits/3a76e3129fd0d19f6d11f18d3121035a2c41de7e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylelint-lsp/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
index 0749b80460e4..6c5a6f110676 100644
--- a/pkgs/by-name/st/stylelint-lsp/package.nix
+++ b/pkgs/by-name/st/stylelint-lsp/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  bashNonInteractive,
   lib,
   nodejs-slim,
   pnpm_11,
@@ -25,6 +26,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-qRc67tvgncERh6FDJdydN6aL/a5bVSsQQir3KPp1cFk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     nodejs-slim
     pnpmConfigHook
@@ -32,6 +36,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     pnpm
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of the node_modules/.bin shims
+    nodejs-slim # Shebang of dist/index.js
+  ];
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
