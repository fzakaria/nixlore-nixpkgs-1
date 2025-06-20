From: "vai" <vai.sriv@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.timple: init at 0.1.8
Date: Fri, 20 Jun 2025 02:22:38 +0000
Message-ID: <418308.patch.5de22fc6efad@nixpkgs.nixlore.dev>
In-Reply-To: <418308@nixpkgs.nixlore.dev>
References: <418308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418308/commits/5de22fc6efade86a001a738f7f179d4acdf86231
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply @emaryn 's suggestions from code review

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>

Apply suggestions from code review

Co-authored-by: Ryan Omasta <git@ryand.ca>
Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>

fix test suite

Apply suggestions from code review

Co-authored-by: Aleksanaa <me@aleksana.moe>
---
 .../python-modules/timple/default.nix         | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/timple/default.nix

diff --git a/pkgs/development/python-modules/timple/default.nix b/pkgs/development/python-modules/timple/default.nix
new file mode 100644
index 000000000000..027bdffbd548
--- /dev/null
+++ b/pkgs/development/python-modules/timple/default.nix
@@ -0,0 +1,64 @@
+{
+  # lib & utils
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  nix-update-script,
+  setuptools,
+
+  # deps
+  matplotlib,
+  numpy,
+
+  # tests
+  pytestCheckHook,
+  pandas,
+}:
+
+buildPythonPackage rec {
+  pname = "timple";
+  version = "0.1.8";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "theOehrly";
+    repo = "timple";
+    tag = "v${version}";
+    hash = "sha256-tfw+m1ZrU5A9KbXmMS4c1AIP4f/9YT3/o7HRb/uxUSM";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    matplotlib
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pandas
+  ];
+  pythonImportsCheck = [ "timple" ];
+
+  disabledTests = [
+    # wants write access to nix store
+    "test_mpl_default_functionality"
+  ];
+  disabledTestPaths = [
+    # gui plotting tests
+    "timple/tests/test_timple.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/theOehrly/timple/releases/tag/v${version}";
+    description = "Extended functionality for plotting timedelta-like values with Matplotlib";
+    homepage = "https://github.com/theOehrly/timple";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vaisriv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79acec4ff1e0..a92ca880e7e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17555,6 +17555,8 @@ self: super: with self; {
 
   timm = callPackage ../development/python-modules/timm { };
 
+  timple = callPackage ../development/python-modules/timple { };
+
   timy = callPackage ../development/python-modules/timy { };
 
   tiny-cuda-nn = toPythonModule (
