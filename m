From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kestra: init at 0.20.0
Date: Mon, 16 Dec 2024 15:25:27 +0000
Message-ID: <365630.patch.5b5048daf4be@nixpkgs.nixlore.dev>
In-Reply-To: <365630@nixpkgs.nixlore.dev>
References: <365630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365630/commits/5b5048daf4bef2cb89e5e5b9447d2a11f4a3390d
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kestra/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/kestra/default.nix

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
new file mode 100644
index 000000000000..474b7fa0024f
--- /dev/null
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pytestCheckHook,
+  requests-mock,
+}:
+buildPythonPackage rec {
+  pname = "kestra";
+  version = "0.20.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kestra-io";
+    repo = "libs";
+    rev = "v${version}";
+    hash = "sha256-Ck0eM3YZRRoORN77e46J9CG5Uj6Y7fNdVWAErT7LbpA=";
+  };
+
+  sourceRoot = "${src.name}/python";
+
+  build-system = [
+    setuptools
+  ];
+
+  preBuild = ''
+    # Required for building the library (https://github.com/kestra-io/libs/blob/v0.20.0/python/setup.py#L20)
+    # The path resolve to CWD, so README.md isn't picked in the parent folder
+    ln -s ../README.md README.md
+  '';
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "kestra"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = {
+    description = "Infinitely scalable orchestration and scheduling platform, creating, running, scheduling, and monitoring millions of complex pipelines";
+    homepage = "https://github.com/kestra-io/libs";
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [ DataHearth ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 639d37ce3575..6988aa16a8a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6925,6 +6925,8 @@ self: super: with self; {
 
   kerberos = callPackage ../development/python-modules/kerberos { };
 
+  kestra = callPackage ../development/python-modules/kestra { };
+
   keyboard = callPackage ../development/python-modules/keyboard { };
 
   keyring = callPackage ../development/python-modules/keyring { };
