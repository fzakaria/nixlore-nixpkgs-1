From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.msmart-ng: init at 2024.9.0
Date: Fri, 19 Jul 2024 12:06:55 +0000
Message-ID: <328419.patch.67c088da7f33@nixpkgs.nixlore.dev>
In-Reply-To: <328419@nixpkgs.nixlore.dev>
References: <328419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328419/commits/67c088da7f3393e85addfee58ff6a96f469a5344
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python library for local control of Midea (and associated brands) smart
air conditioners.

Co-authored-by: emilylange <git@emilylange.de>
---
 .../python-modules/msmart-ng/default.nix      | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/msmart-ng/default.nix

diff --git a/pkgs/development/python-modules/msmart-ng/default.nix b/pkgs/development/python-modules/msmart-ng/default.nix
new file mode 100644
index 000000000000..0612e47799d4
--- /dev/null
+++ b/pkgs/development/python-modules/msmart-ng/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  httpx,
+  pycryptodome,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "msmart-ng";
+  version = "2024.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mill1000";
+    repo = "midea-msmart";
+    rev = version;
+    hash = "sha256-djo+sINurnrt0GO8045bgNstjh+yl+CE2GJ1vWivAqY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    httpx
+    pycryptodome
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # network access
+    "msmart/tests/test_cloud.py"
+  ];
+
+  pythonImportsCheck = [ "msmart" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/mill1000/midea-msmart/releases/tag/${version}";
+    description = "Python library for local control of Midea (and associated brands) smart air conditioners";
+    homepage = "https://github.com/mill1000/midea-msmart";
+    license = licenses.mit;
+    mainProgram = "msmart-ng";
+    maintainers = with maintainers; [
+      hexa
+      emilylange
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b31e805460b6..5aad9bb6c410 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7969,6 +7969,8 @@ self: super: with self; {
 
   msldap = callPackage ../development/python-modules/msldap { };
 
+  msmart-ng = callPackage ../development/python-modules/msmart-ng { };
+
   msoffcrypto-tool = callPackage ../development/python-modules/msoffcrypto-tool { };
 
   msprime = callPackage ../development/python-modules/msprime { };
