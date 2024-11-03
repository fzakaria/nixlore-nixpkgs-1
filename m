From: "Jorik" <vanveenjorik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.textual-autocomplete: init at 3.0.0a13
Date: Sun, 03 Nov 2024 14:07:24 +0000
Message-ID: <353386.patch.9305c76f0611@nixpkgs.nixlore.dev>
In-Reply-To: <353386@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386/commits/9305c76f0611489e0fb894f0fd927ee8cd0e8c2e
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-autocomplete/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-autocomplete/default.nix

diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
new file mode 100644
index 000000000000..c609a33b77b0
--- /dev/null
+++ b/pkgs/development/python-modules/textual-autocomplete/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  poetry-core,
+  textual,
+  typing-extensions,
+  hatchling,
+}:
+python3.pkgs.buildPythonPackage rec {
+  pname = "textual_autocomplete";
+  version = "3.0.0a13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "darrenburns";
+    repo = "textual-autocomplete";
+    rev = "2cb572bf5b1ea0554b396d0833dfb398cb45dc9b";
+    hash = "sha256-jfGYC3xDspwEr+KGApGB05VFuzluDe5S9a/Sjg5HtdI=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+    hatchling
+  ];
+
+  pythonRelaxDeps = true;
+
+  dependencies = [
+    textual
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "textual"
+    "typing_extensions"
+  ];
+
+  meta = {
+    description = "Python library that provides autocomplete capabilities to textual";
+    homepage = "https://pypi.org/project/textual-autocomplete";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jorikvanveen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 481a660c4f47..7c7142b4d791 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16005,6 +16005,8 @@ self: super: with self; {
 
   textual = callPackage ../development/python-modules/textual { };
 
+  textual-autocomplete = callPackage ../development/python-modules/textual-autocomplete { };
+
   textual-dev = callPackage ../development/python-modules/textual-dev { };
 
   textual-fastdatatable = callPackage ../development/python-modules/textual-fastdatatable { };
