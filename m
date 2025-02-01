From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] textualeffects: init at 0.1.3
Date: Sat, 01 Feb 2025 01:30:30 +0000
Message-ID: <378400.patch.6f95ea09266b@nixpkgs.nixlore.dev>
In-Reply-To: <378400@nixpkgs.nixlore.dev>
References: <378400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378400/commits/6f95ea09266bf64898105d88577311e2fa8ea069
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

textualeffects: integrate code-review comments

textualeffects: integrate code-review comments
---
 .../python-modules/textualeffects/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/textualeffects/default.nix

diff --git a/pkgs/development/python-modules/textualeffects/default.nix b/pkgs/development/python-modules/textualeffects/default.nix
new file mode 100644
index 000000000000..889c7314859d
--- /dev/null
+++ b/pkgs/development/python-modules/textualeffects/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  hatchling,
+  terminaltexteffects,
+}:
+
+buildPythonPackage rec {
+  pname = "textualeffects";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-s6LrsCJu/ubDIXQqxQlY2HVbzDc9+FtUE9oBSulUsm8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ terminaltexteffects ];
+
+  pythonImportsCheck = [ "textualeffects" ];
+
+  # no tests implemented
+  doCheck = false;
+
+  meta = {
+    description = "Visual effects for Textual, a TerminalTextEffects wrapper";
+    homepage = "https://github.com/ggozad/textualeffects";
+    changelog = "https://github.com/ggozad/textualeffects/blob/v${version}/CHANGES.txt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gaelj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa133fa125bc..1ab3ea27b453 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16237,6 +16237,8 @@ self: super: with self; {
 
   textual-universal-directorytree = callPackage ../development/python-modules/textual-universal-directorytree { };
 
+  textualeffects = callPackage ../development/python-modules/textualeffects { };
+
   textual-textarea = callPackage ../development/python-modules/textual-textarea { };
 
   testbook = callPackage ../development/python-modules/testbook { };
