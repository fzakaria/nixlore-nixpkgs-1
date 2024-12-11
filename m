From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.term-image: init at 0.7.2
Date: Wed, 11 Dec 2024 20:58:45 +0000
Message-ID: <364361.patch.27d85c99aff1@nixpkgs.nixlore.dev>
In-Reply-To: <364361@nixpkgs.nixlore.dev>
References: <364361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364361/commits/27d85c99aff101ffc921026a40fc49c2654f944f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9675082459ed204deda6f824dcaf93dd5364d34f)
---
 .../python-modules/term-image/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/term-image/default.nix

diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
new file mode 100644
index 000000000000..a0a194b47a3c
--- /dev/null
+++ b/pkgs/development/python-modules/term-image/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  pillow,
+  requests,
+  urwid,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "term-image";
+  version = "0.7.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnonymouX47";
+    repo = "term-image";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uA04KHKLXW0lx1y5brpCDARLac4/C8VmVinVMkEtTdM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    pillow
+  ];
+
+  optional-dependencies = {
+    urwid = [ urwid ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ] ++ optional-dependencies.urwid;
+
+  disabledTestPaths = [
+    # test_url needs online access
+    "tests/test_image/test_url.py"
+  ];
+
+  pythonImportsCheck = [ "term_image" ];
+
+  meta = {
+    description = "Display images in the terminal with python";
+    homepage = "https://github.com/AnonymouX47/term-image";
+    changelog = "https://github.com/AnonymouX47/term-image/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ liff ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 926d140a4f51..ba6e665754bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15010,6 +15010,8 @@ self: super: with self; {
 
   tellduslive = callPackage ../development/python-modules/tellduslive { };
 
+  term-image = callPackage ../development/python-modules/term-image { };
+
   termcolor = callPackage ../development/python-modules/termcolor { };
 
   termgraph = callPackage ../development/python-modules/termgraph { };
