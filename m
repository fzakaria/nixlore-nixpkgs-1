From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.pydiffx: init at 1.1
Date: Sun, 08 Jun 2025 00:56:27 +0000
Message-ID: <414886.patch.47362b472a7a@nixpkgs.nixlore.dev>
In-Reply-To: <414886@nixpkgs.nixlore.dev>
References: <414886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414886/commits/47362b472a7a1c04ff372d3d6fa6f5ac7b42d646
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydiffx/default.nix        | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydiffx/default.nix

diff --git a/pkgs/development/python-modules/pydiffx/default.nix b/pkgs/development/python-modules/pydiffx/default.nix
new file mode 100644
index 000000000000..a9f48efd2dd2
--- /dev/null
+++ b/pkgs/development/python-modules/pydiffx/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  six,
+  pytestCheckHook,
+  kgb,
+}:
+
+buildPythonPackage rec {
+  pname = "pydiffx";
+  version = "1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "beanbaginc";
+    repo = "diffx";
+    tag = "pydiffx/release-${version}";
+    hash = "sha256-oJjHrg1X02SmNJKbWbTPc0kycI+jLj0C4eUFFXwb+TA=";
+  };
+
+  sourceRoot = "${src.name}/python";
+
+  postPatch = ''
+    substituteInPlace pydiffx/tests/testcases.py \
+      --replace-fail "assertRaisesRegexp" "assertRaisesRegex"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  pythonImportsCheck = [ "pydiffx" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    kgb
+  ];
+
+  meta = {
+    description = "DiffX file format and utilities";
+    homepage = "https://github.com/beanbaginc/diffx";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee66b803a3c0..670c7b30b00a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6482,6 +6482,8 @@ self: super: with self; {
 
   horizon-eda = callPackage ../development/python-modules/horizon-eda { inherit (pkgs) horizon-eda; };
 
+  housekeeping = callPackage ../development/python-modules/housekeeping { };
+
   howdoi = callPackage ../development/python-modules/howdoi { };
 
   hpack = callPackage ../development/python-modules/hpack { };
@@ -12377,6 +12379,8 @@ self: super: with self; {
 
   pydicom-seg = callPackage ../development/python-modules/pydicom-seg { };
 
+  pydiffx = callPackage ../development/python-modules/pydiffx { };
+
   pydigiham = callPackage ../development/python-modules/pydigiham { };
 
   pydiscourse = callPackage ../development/python-modules/pydiscourse { };
