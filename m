From: "Lyndon Sanche" <lsanche@lyndeno.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.bodil.blueprint-gtk: init at 0.2.0
Date: Mon, 24 Feb 2025 19:00:27 +0000
Message-ID: <384836.patch.876edfb33785@nixpkgs.nixlore.dev>
In-Reply-To: <384836@nixpkgs.nixlore.dev>
References: <384836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384836/commits/876edfb33785759c94fede408be1891d8e2e2e62
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bodil.blueprint-gtk/default.nix           | 19 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/bodil.blueprint-gtk/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/bodil.blueprint-gtk/default.nix b/pkgs/applications/editors/vscode/extensions/bodil.blueprint-gtk/default.nix
new file mode 100644
index 000000000000..40227103c9b2
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/bodil.blueprint-gtk/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "blueprint-gtk";
+    publisher = "bodil";
+    version = "0.2.0";
+    hash = "sha256-A4H/o/HsjQKKee46VZJsjY7EB+1iOm4RWxHKcRLmkEY=";
+  };
+
+  meta = {
+    description = "Gtk Blueprint language support.";
+    license = lib.licenses.lgpl3;
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=bodil.blueprint-gtk";
+    maintainers = [ lib.maintainers.lyndeno ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e01c1bd7d952..290ee84c877a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -762,6 +762,8 @@ let
         };
       };
 
+      bodil.blueprint-gtk = callPackage ./bodil.blueprint-gtk { };
+
       bradgashler.htmltagwrap = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "bradgashler";
