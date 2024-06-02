From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python312Packages.plum-dispatch: init at 2.4.1
Date: Sun, 02 Jun 2024 14:24:51 +0000
Message-ID: <316678.patch.9b13b30afa93@nixpkgs.nixlore.dev>
In-Reply-To: <316678@nixpkgs.nixlore.dev>
References: <316678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316678/commits/9b13b30afa93f77e4d2994879901b188efbe8430
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plum-dispatch/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/plum-dispatch/default.nix

diff --git a/pkgs/development/python-modules/plum-dispatch/default.nix b/pkgs/development/python-modules/plum-dispatch/default.nix
new file mode 100644
index 000000000000..f221549f08a7
--- /dev/null
+++ b/pkgs/development/python-modules/plum-dispatch/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  sybil,
+  numpy,
+  ipython,
+  hatchling,
+  beartype,
+  rich,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-cov,
+}:
+
+buildPythonPackage rec {
+  pname = "plum-dispatch";
+  version = "2.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "beartype";
+    repo = "plum";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-q235pinc9B1YgA2/HUIldEwEO7uIgMg7lcd9Ogfd3LQ=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    beartype
+    rich
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    sybil
+    numpy
+    ipython
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  pythonImportsCheck = [ "plum" ];
+
+  meta = {
+    description = "Multiple dispatch in Python";
+    homepage = "https://github.com/beartype/plum";
+    changelog = "https://github.com/beartype/plum/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78b555c30e98..934469dd136f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10245,6 +10245,8 @@ self: super: with self; {
 
   plugwise = callPackage ../development/python-modules/plugwise { };
 
+  plum-dispatch = callPackage ../development/python-modules/plum-dispatch { };
+
   plum-py = callPackage ../development/python-modules/plum-py { };
 
   plumbum = callPackage ../development/python-modules/plumbum { };
