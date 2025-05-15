From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_vscode-extensions.dbaeumer.vscode-eslint:_refactor,?= =?utf-8?q?_move_into_its_own_directory,_provide_default_working_configura?= =?utf-8?q?tion_=E2=94=82?=
Date: Thu, 15 May 2025 15:33:02 +0000
Message-ID: <407386.patch.a6049de7ae0b@nixpkgs.nixlore.dev>
In-Reply-To: <407386@nixpkgs.nixlore.dev>
References: <407386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407386/commits/a6049de7ae0b322214979d2368afcf99bcf2c87e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbaeumer.vscode-eslint/default.nix        | 37 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     | 17 +--------
 2 files changed, 38 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dbaeumer.vscode-eslint/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/dbaeumer.vscode-eslint/default.nix b/pkgs/applications/editors/vscode/extensions/dbaeumer.vscode-eslint/default.nix
new file mode 100644
index 000000000000..1e4a7d7069a1
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/dbaeumer.vscode-eslint/default.nix
@@ -0,0 +1,37 @@
+{
+  jq,
+  lib,
+  moreutils,
+  vscode-utils,
+  eslint,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-eslint";
+    publisher = "dbaeumer";
+    version = "3.0.13";
+    hash = "sha256-l5VvhQPxPaQsPhXUbFW2yGJjaqnNvijn4QkXPjf1WXo=";
+  };
+
+  nativeBuildInputs = [
+    jq
+    moreutils
+  ];
+
+  buildInputs = [ eslint ];
+
+  postInstall = ''
+    cd "$out/$installPrefix"
+    jq '.contributes.configuration.properties."eslint.nodePath".default = "${eslint}/lib/node_modules"' package.json | sponge package.json
+  '';
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/dbaeumer.vscode-eslint/changelog";
+    description = "Integrates ESLint JavaScript into VS Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint";
+    homepage = "https://github.com/Microsoft/vscode-eslint";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.datafoo ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index cc9b7389a565..9a15e1dd2f11 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1308,22 +1308,7 @@ let
         };
       };
 
-      dbaeumer.vscode-eslint = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-eslint";
-          publisher = "dbaeumer";
-          version = "3.0.13";
-          hash = "sha256-l5VvhQPxPaQsPhXUbFW2yGJjaqnNvijn4QkXPjf1WXo=";
-        };
-        meta = {
-          changelog = "https://marketplace.visualstudio.com/items/dbaeumer.vscode-eslint/changelog";
-          description = "Integrates ESLint JavaScript into VS Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint";
-          homepage = "https://github.com/Microsoft/vscode-eslint";
-          license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.datafoo ];
-        };
-      };
+      dbaeumer.vscode-eslint = callPackage ./dbaeumer.vscode-eslint { };
 
       dendron.adjust-heading-level = callPackage ./dendron.adjust-heading-level { };
 
