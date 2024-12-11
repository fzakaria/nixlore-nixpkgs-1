From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyituran: init at 0.1.4
Date: Wed, 11 Dec 2024 16:50:37 +0000
Message-ID: <364273.patch.e45aeef5dca3@nixpkgs.nixlore.dev>
In-Reply-To: <364273@nixpkgs.nixlore.dev>
References: <364273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364273/commits/e45aeef5dca300f866db930034114a15280ba640
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to interact with the Ituran web service

https://github.com/shmuelzon/pyituran
---
 .../python-modules/pyituran/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyituran/default.nix

diff --git a/pkgs/development/python-modules/pyituran/default.nix b/pkgs/development/python-modules/pyituran/default.nix
new file mode 100644
index 000000000000..ce46b1daceb6
--- /dev/null
+++ b/pkgs/development/python-modules/pyituran/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyituran";
+  version = "0.1.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "shmuelzon";
+    repo = "pyituran";
+    rev = "refs/tags/${version}";
+    hash = "sha256-rgPW+z70Z9wRzPbPtWUHb80vCccWJlEs18Y6llIeipo=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'os.environ["VERSION"]' '"${version}"'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyituran" ];
+
+  meta = {
+    description = "Module to interact with the Ituran web service";
+    homepage = "https://github.com/shmuelzon/pyituran";
+    changelog = "https://github.com/shmuelzon/pyituran/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fecbbeecaa84..e00bcd16a5c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10500,6 +10500,8 @@ self: super: with self; {
 
   pyisy = callPackage ../development/python-modules/pyisy { };
 
+  pyituran = callPackage ../development/python-modules/pyituran { };
+
   pyixapi = callPackage ../development/python-modules/pyixapi { };
 
   pykcs11 = callPackage ../development/python-modules/pykcs11 { };
