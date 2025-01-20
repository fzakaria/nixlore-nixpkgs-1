From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: fix devmode for manuals
Date: Mon, 20 Jan 2025 00:09:04 +0000
Message-ID: <375194.patch.4e2ae289ce87@nixpkgs.nixlore.dev>
In-Reply-To: <375194@nixpkgs.nixlore.dev>
References: <375194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375194/commits/4e2ae289ce87dd25ae5ebea101900f34686f986a
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hard-coding a relative path will use the calling process's working
directory, but we want the path relative to the Nix expression.
---
 doc/doc-support/package.nix | 2 +-
 nixos/doc/manual/shell.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index bc5566f3cbd3..f316656a585c 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -110,7 +110,7 @@ stdenvNoCC.mkDerivation (
       shell =
         let
           devmode' = devmode.override {
-            buildArgs = "./.";
+            buildArgs = toString ../.;
             open = "/share/doc/nixpkgs/manual.html";
           };
           nixos-render-docs-redirects' = writeShellScriptBin "redirects" "${lib.getExe nixos-render-docs-redirects} --file ${toString ../redirects.json} $@";
diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
index 4f6ab400f22c..6e9d253e4718 100644
--- a/nixos/doc/manual/shell.nix
+++ b/nixos/doc/manual/shell.nix
@@ -7,7 +7,7 @@ let
   common = import ./common.nix;
   inherit (common) outputPath indexPath;
   devmode = pkgs.devmode.override {
-    buildArgs = "../../release.nix -A manualHTML.${builtins.currentSystem}";
+    buildArgs = ''${toString ../../release.nix} -A manualHTML.${builtins.currentSystem}'';
     open = "/${outputPath}/${indexPath}";
   };
   nixos-render-docs-redirects = pkgs.writeShellScriptBin "redirects" "${pkgs.lib.getExe pkgs.nixos-render-docs-redirects} --file ${toString ./redirects.json} $@";
