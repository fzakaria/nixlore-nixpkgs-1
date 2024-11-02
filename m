From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.textstat: init at 0.7.4
Date: Sat, 02 Nov 2024 00:43:14 +0000
Message-ID: <353033.patch.2d1b8b66767f@nixpkgs.nixlore.dev>
In-Reply-To: <353033@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033/commits/2d1b8b66767f3b4a0d59fe6ef59f4ccfd5d45b2e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textstat/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/textstat/default.nix

diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
new file mode 100644
index 000000000000..127c6f453a92
--- /dev/null
+++ b/pkgs/development/python-modules/textstat/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyphen,
+  pytestCheckHook,
+  pytest,
+}:
+buildPythonPackage rec {
+  version = "0.7.4";
+  pname = "textstat";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "textstat";
+    repo = "textstat";
+    rev = version;
+    hash = "sha256-UOCWsIdoVGxmkro4kNBYNMYhA3kktngRDxKjo6o+GXY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest
+  ];
+
+  dependencies = [
+    setuptools
+    pyphen
+  ];
+
+  pythonImportsCheck = [
+    "textstat"
+  ];
+
+  pytestFlagsArray = [
+    "test.py"
+  ];
+
+  meta = {
+    description = "Python package to calculate readability statistics of a text object";
+    homepage = "https://textstat.org";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dcda69d72705..f7c77ff849da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15616,6 +15616,8 @@ self: super: with self; {
 
   textparser = callPackage ../development/python-modules/textparser { };
 
+  textstat = callPackage ../development/python-modules/textstat { };
+
   textual = callPackage ../development/python-modules/textual { };
 
   textual-dev = callPackage ../development/python-modules/textual-dev { };
