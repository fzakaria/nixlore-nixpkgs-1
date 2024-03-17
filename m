From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.plum-dispatch: init at 2.8.0
Date: Sun, 17 Mar 2024 19:58:01 +0000
Message-ID: <296740.patch.4b9ea089ef32@nixpkgs.nixlore.dev>
In-Reply-To: <296740@nixpkgs.nixlore.dev>
References: <296740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296740/commits/4b9ea089ef32befcdebf33a9484da536b2f435d8
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../python-modules/plum-dispatch/default.nix  | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/plum-dispatch/default.nix

diff --git a/pkgs/development/python-modules/plum-dispatch/default.nix b/pkgs/development/python-modules/plum-dispatch/default.nix
new file mode 100644
index 000000000000..47084c0356ed
--- /dev/null
+++ b/pkgs/development/python-modules/plum-dispatch/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  pythonAtLeast,
+  fetchPypi,
+  hatch,
+  hatch-vcs,
+  hatch-mypyc,
+  ipython,
+  numpy,
+  pytestCheckHook,
+  pytest-cov-stub,
+  sybil,
+  beartype,
+  typing-extensions,
+  rich,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "plum-dispatch";
+  version = "2.8.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "plum_dispatch";
+    inherit (finalAttrs) version;
+    hash = "sha256-RT/HvGfSo5SSyDSwDJTYFocdFItaCl0/SeK78jkeJhk=";
+  };
+
+  # https://github.com/beartype/plum/pull/225
+  disabled = pythonAtLeast "3.14";
+
+  build-system = [
+    hatch
+    hatch-vcs
+    hatch-mypyc
+  ];
+
+  dependencies = [
+    beartype
+    typing-extensions
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ipython
+    numpy
+    pytest-cov-stub
+    sybil
+  ];
+
+  disabledTests = lib.optional stdenv.hostPlatform.isDarwin "test_methodlist_repr";
+
+  pythonImportsCheck = [ "plum" ];
+
+  meta = {
+    homepage = "https://beartype.github.io/plum";
+    changelog = "https://github.com/beartype/plum/releases/tag/v${finalAttrs.version}";
+    description = "Multiple dispatch in Python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a21ae262dab..8287f6cc3a6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12630,6 +12630,8 @@ self: super: with self; {
 
   plugwise = callPackage ../development/python-modules/plugwise { };
 
+  plum-dispatch = callPackage ../development/python-modules/plum-dispatch { };
+
   plum-py = callPackage ../development/python-modules/plum-py { };
 
   plumbum = callPackage ../development/python-modules/plumbum { };
