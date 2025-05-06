From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.betterthantomorrow.calva: 2.0.502 -> 2.0.508
Date: Tue, 06 May 2025 14:13:40 +0000
Message-ID: <404650.patch.6e3b6caf7bfb@nixpkgs.nixlore.dev>
In-Reply-To: <404650@nixpkgs.nixlore.dev>
References: <404650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404650/commits/6e3b6caf7bfb8fb1fc62c4162a2573b89a3f5a93
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../betterthantomorrow.calva/default.nix      | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix b/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
index 03cc504645f4..87248681a190 100644
--- a/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
@@ -1,27 +1,36 @@
 {
+  lib,
   clojure-lsp,
   jq,
-  lib,
   moreutils,
   vscode-utils,
+  vscode-extension-update-script,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "calva";
     publisher = "betterthantomorrow";
-    version = "2.0.502";
-    hash = "sha256-TEU1+8IUz0GqWoB2DSE+TzyHFLL0nMSMiZyzWD6IoEA=";
+    version = "2.0.508";
+    hash = "sha256-9iR42yQAW9wXcTkKeF7TuWFjm/D85V3+CbaZ8LxEu8k=";
   };
+
   nativeBuildInputs = [
     jq
     moreutils
   ];
+
   postInstall = ''
     cd "$out/$installPrefix"
     jq '.contributes.configuration[0].properties."calva.clojureLspPath".default = "${clojure-lsp}/bin/clojure-lsp"' package.json | sponge package.json
   '';
-  meta = {
-    license = lib.licenses.mit;
+
+  passthru.updateScript = vscode-extension-update-script {
+    extraArgs = [
+      "--override-filename"
+      "pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix"
+    ];
   };
+
+  meta.license = lib.licenses.mit;
 }
