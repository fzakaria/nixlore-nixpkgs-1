From: "Alex Kireeff" <alexkireeff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] * added rlcard
Date: Wed, 31 Jan 2024 23:44:13 +0000
Message-ID: <285389.patch.be4790a3cd33@nixpkgs.nixlore.dev>
In-Reply-To: <285389@nixpkgs.nixlore.dev>
References: <285389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285389/commits/be4790a3cd334ffe3b4f9aa4b0bb89ba8e63d008
X-GitHub-Login: alexkireeff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rlcard/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/rlcard/default.nix

diff --git a/pkgs/development/python-modules/rlcard/default.nix b/pkgs/development/python-modules/rlcard/default.nix
new file mode 100644
index 000000000000..b4f5c22ed3fa
--- /dev/null
+++ b/pkgs/development/python-modules/rlcard/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, gitdb
+, gitpython
+, matplotlib
+, numpy
+, pip
+, setuptools
+, termcolor
+, torch
+, unittestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "rlcard";
+  version = "7fc56edebe9a2e39c94f872edd8dbe325c61b806";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "datamllab";
+    repo = "rlcard";
+    rev = version;
+    hash = "sha256-kQ1gWP7l/0vLsi7YcLJSskNEGNH8HaOBm4yJ7GSkSE4=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    termcolor
+  ];
+
+  pythonImportsCheck = [
+    "rlcard"
+  ];
+
+  nativeCheckInputs = [
+    gitdb
+    gitpython
+    matplotlib
+    pip
+    torch
+    unittestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "A Toolkit for Reinforcement Learning in Card Games.";
+    homepage = "https://github.com/datamllab/rlcard";
+    license = licenses.mit;
+    maintainers = with maintainers; [ alexkireeff ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2893fb885f44..936a349f974a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12714,6 +12714,8 @@ self: super: with self; {
 
   rlax = callPackage ../development/python-modules/rlax { };
 
+  rlcard = callPackage ../development/python-modules/rlcard { };
+
   rlp = callPackage ../development/python-modules/rlp { };
 
   rmcl = callPackage ../development/python-modules/rmcl { };
