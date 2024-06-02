From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.great-tables: init at 0.9.0
Date: Sun, 02 Jun 2024 14:24:54 +0000
Message-ID: <316678.patch.716a96ca9aa6@nixpkgs.nixlore.dev>
In-Reply-To: <316678@nixpkgs.nixlore.dev>
References: <316678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316678/commits/716a96ca9aa614616008da0811aa9f5b54cd746b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/great-tables/default.nix   | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/great-tables/default.nix

diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
new file mode 100644
index 000000000000..27219634d008
--- /dev/null
+++ b/pkgs/development/python-modules/great-tables/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  babel,
+  commonmark,
+  fetchFromGitHub,
+  htmltools,
+  importlib-metadata,
+  importlib-resources,
+  numpy,
+  pillow,
+  selenium,
+  setuptools,
+  setuptools-scm,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "great-tables";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "posit-dev";
+    repo = "great-tables";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-FLRuSqGKGKFbhj9t+iOm+E5oimkEzmmX3lqHYuJ6FU8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    babel
+    commonmark
+    htmltools
+    importlib-metadata
+    importlib-resources
+    numpy
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    extra = [
+      pillow
+      selenium
+    ];
+  };
+
+  # need high version of polars
+  doCheck = false;
+
+  pythonImportsCheck = [ "great_tables" ];
+
+  meta = {
+    description = "Make awesome display tables using Python";
+    homepage = "https://github.com/posit-dev/great-tables";
+    changelog = "https://github.com/posit-dev/great-tables/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d0042233184..26957e0200cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5151,6 +5151,8 @@ self: super: with self; {
 
   greatfet = callPackage ../development/python-modules/greatfet { };
 
+  great-tables = callPackage ../development/python-modules/great-tables { };
+
   greeclimate = callPackage ../development/python-modules/greeclimate { };
 
   green = callPackage ../development/python-modules/green { };
