From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.terminaltables3: init at 4.0.0-unstable-2024-07-21
Date: Sat, 09 Nov 2024 07:37:10 +0000
Message-ID: <354697.patch.ca49d19831ac@nixpkgs.nixlore.dev>
In-Reply-To: <354697@nixpkgs.nixlore.dev>
References: <354697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354697/commits/ca49d19831ac90a954b44d9c3450bab543e2ff43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate simple tables in terminals from a nested list of strings

https://github.com/matthewdeanmartin/terminaltables3
---
 .../terminaltables3/default.nix               | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/terminaltables3/default.nix

diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
new file mode 100644
index 000000000000..ea4351ea7007
--- /dev/null
+++ b/pkgs/development/python-modules/terminaltables3/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  colorama,
+  colorclass,
+  fetchFromGitHub,
+  poetry-core,
+  pytest-cov-stub,
+  pytest-xdist,
+  pytestCheckHook,
+  pythonOlder,
+  termcolor,
+}:
+
+buildPythonPackage rec {
+  pname = "terminaltables3";
+  version = "4.0.0-unstable-2024-07-21";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "matthewdeanmartin";
+    repo = "terminaltables3";
+    #rev = "refs/tags/v${version}";
+    rev = "f1c465b36eb9b91a984d8864b21376e7c37075b8";
+    hash = "sha256-UcEovh1Eb4QNPwLGDjCphPlJSSkOdhCJ2fK3tuSWOTc=";
+  };
+
+  build-system = [ poetry-core ];
+
+  nativeCheckInputs = [
+    colorama
+    colorclass
+    pytest-cov-stub
+    pytest-xdist
+    pytestCheckHook
+    termcolor
+  ];
+
+  pythonImportsCheck = [ "terminaltables3" ];
+
+  disabledTests = [
+    # Tests are comparing CLI output
+    "test_color"
+    "test_colors"
+    "test_height"
+    "test_width"
+  ];
+
+  meta = {
+    description = "Generate simple tables in terminals from a nested list of strings";
+    homepage = "https://github.com/matthewdeanmartin/terminaltables3";
+    changelog = "https://github.com/matthewdeanmartin/terminaltables3/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 48a04dffe93b..5343c8c0fe05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15660,6 +15660,8 @@ self: super: with self; {
 
   terminaltables = callPackage ../development/python-modules/terminaltables { };
 
+  terminaltables3 = callPackage ../development/python-modules/terminaltables3 { };
+
   terminaltexteffects = callPackage ../development/python-modules/terminaltexteffects { };
 
   termplotlib = callPackage ../development/python-modules/termplotlib { };
