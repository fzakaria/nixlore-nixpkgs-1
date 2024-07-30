From: "mattkang" <2027430+mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Tue, 30 Jul 2024 04:08:11 +0000
Message-ID: <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
In-Reply-To: <331006@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006/commits/0034d8f393259017124b9f74b12702b1bc9e45bc
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mdformat-wikilink/default.nix             | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdformat-wikilink/default.nix

diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
new file mode 100644
index 000000000000..0c3c119a632b
--- /dev/null
+++ b/pkgs/development/python-modules/mdformat-wikilink/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  markdown-it-py,
+  mdformat,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "mdformat-wikilink";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tmr232";
+    repo = "mdformat-wikilink";
+    tag = "v${version}";
+    hash = "sha256-KOPh9iZfb3GCvslQeYBgqNaOyqtWi2llkaiWE7nmcJo=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    markdown-it-py
+    mdformat
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "mdformat_wikilink" ];
+
+  meta = {
+    description = "Mdformat plugin for ensuring that wiki-style links are preserved during formatting";
+    homepage = "https://github.com/tmr232/mdformat-wikilink";
+    changelog = "https://github.com/tmr232/mdformat-wikilink/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mattkang ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c4cc55a5389..b94d2dcd005b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7517,6 +7517,7 @@ self: super: with self; {
   mdformat-simple-breaks = callPackage ../development/python-modules/mdformat-simple-breaks { };
   mdformat-tables = callPackage ../development/python-modules/mdformat-tables { };
   mdformat-toc = callPackage ../development/python-modules/mdformat-toc { };
+  mdformat-wikilink = callPackage ../development/python-modules/mdformat-wikilink { };
 
   mdit-py-plugins = callPackage ../development/python-modules/mdit-py-plugins { };
 
