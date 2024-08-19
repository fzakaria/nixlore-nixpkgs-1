From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.pyperclipfix: init at 1.9.4-unstable-01-23
Date: Mon, 19 Aug 2024 17:43:38 +0000
Message-ID: <335869.patch.9c2919e7c813@nixpkgs.nixlore.dev>
In-Reply-To: <335869@nixpkgs.nixlore.dev>
References: <335869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335869/commits/9c2919e7c813ed1c08c64d7936b82b0ee78456fd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyperclipfix/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyperclipfix/default.nix

diff --git a/pkgs/development/python-modules/pyperclipfix/default.nix b/pkgs/development/python-modules/pyperclipfix/default.nix
new file mode 100644
index 000000000000..2c17833ff0e7
--- /dev/null
+++ b/pkgs/development/python-modules/pyperclipfix/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage {
+  version = "1.9.4-unstable-2024-01-23";
+  pname = "pyperclipfix";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AuroraWright";
+    repo = "pyperclipfix";
+    rev = "8c6c61de35b44ddbc927b37ade5579825db40826"; # no tags
+    hash = "sha256-sREtSNEMj0Q+XWQsJu/7u9M1UdiocDq/YkrCPGRLhHA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    substituteInPlace tests/test_pyperclip.py \
+      --replace-fail "pyperclip" "pyperclipfix"
+  '';
+
+  pythonImportsCheck = [ "pyperclipfix" ];
+
+  # test file is trying to import pyperclip
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/AuroraWright/pyperclipfix";
+    license = lib.licenses.bsd3;
+    description = "Cross-platform clipboard module with various fixes";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b427816903d0..544b1df9a562 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12581,6 +12581,8 @@ self: super: with self; {
 
   pyperclip = callPackage ../development/python-modules/pyperclip { };
 
+  pyperclipfix = callPackage ../development/python-modules/pyperclipfix { };
+
   pyperscan = callPackage ../development/python-modules/pyperscan { };
 
   pyperf = callPackage ../development/python-modules/pyperf { };
