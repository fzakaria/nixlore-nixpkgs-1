From: "Matthieu Daniel-Thomas" <matthieu.daniel-thomas@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.nsd.vscode-epics: init at 1.1.0
Date: Thu, 14 Nov 2024 17:01:16 +0000
Message-ID: <355941.patch.c45a3c360458@nixpkgs.nixlore.dev>
In-Reply-To: <355941@nixpkgs.nixlore.dev>
References: <355941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355941/commits/c45a3c3604585572af39d8768826a90d134167c2
X-GitHub-Login: Rider128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix      |  2 ++
 .../extensions/nsd.vscode-epics/default.nix    | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/nsd.vscode-epics/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b3b63b458e00..3945a5af746b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3803,6 +3803,8 @@ let
         };
       };
 
+      nsd.vscode-epics = callPackage ./nsd.vscode-epics { };
+
       ocamllabs.ocaml-platform = buildVscodeMarketplaceExtension {
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/ocamllabs.ocaml-platform/changelog";
diff --git a/pkgs/applications/editors/vscode/extensions/nsd.vscode-epics/default.nix b/pkgs/applications/editors/vscode/extensions/nsd.vscode-epics/default.nix
new file mode 100644
index 000000000000..8872e356c61f
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/nsd.vscode-epics/default.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-epics";
+    publisher = "nsd";
+    version = "1.1.0";
+    hash = "sha256-ljd0UFFv0hA5jiM6xl4xOjM+z7u9I+H8O/j6m/U5U2c=";
+  };
+  meta = {
+    description = "EPICS syntax highlighting and tools";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=nsd.vscode-epics";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.minijackson ];
+  };
+}
