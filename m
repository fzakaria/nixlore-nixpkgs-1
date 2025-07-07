From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails: 2.10.1 -> 2.10.2
Date: Mon, 07 Jul 2025 19:46:31 +0000
Message-ID: <423301.patch.50c0f8bdeaab@nixpkgs.nixlore.dev>
In-Reply-To: <423301@nixpkgs.nixlore.dev>
References: <423301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423301/commits/50c0f8bdeaab434490cd9355ecd9f25b6f7e5e90
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wailsapp/wails/compare/refs/tags/v2.10.1...refs/tags/v2.10.2
---
 pkgs/development/tools/wails/default.nix | 32 +++++++++++++++---------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
index 946b4f3a1dcb..ef5fa1b54562 100644
--- a/pkgs/development/tools/wails/default.nix
+++ b/pkgs/development/tools/wails/default.nix
@@ -11,22 +11,24 @@
   # Linux specific dependencies
   gtk3,
   webkitgtk_4_0,
+
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "wails";
-  version = "2.10.1";
+  version = "2.10.2";
+
+  src = fetchFromGitHub {
+    owner = "wailsapp";
+    repo = "wails";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b0ns2cXlUT5tPbVEOzQGftxoUqGEDuzj+2KDxNnfs4c=";
+  };
 
-  src =
-    fetchFromGitHub {
-      owner = "wailsapp";
-      repo = "wails";
-      tag = "v${version}";
-      hash = "sha256-PLlr2iBvYwJBvozQGvM68Xp3ts7Pt75hGhNZmMhNqbI=";
-    }
-    + "/v2";
+  sourceRoot = "${finalAttrs.src.name}/v2";
 
-  vendorHash = "sha256-7f7QJv2PM7/CG30bWSDP4+wuhi5Aa9rXT5voHm+QivE=";
+  vendorHash = "sha256-u1NoAHxBSzw44W3l5MzMxMUjgrfM9EDkKwR4GAPQBVE=";
 
   proxyVendor = true;
 
@@ -84,6 +86,12 @@ buildGoModule rec {
       --set CGO_LDFLAGS "-L${lib.makeLibraryPath [ zlib ]}"
   '';
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "version";
+
   meta = {
     description = "Build applications using Go + HTML + CSS + JS";
     homepage = "https://wails.io";
@@ -92,4 +100,4 @@ buildGoModule rec {
     mainProgram = "wails";
     platforms = lib.platforms.unix;
   };
-}
+})
