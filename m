From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mypermobil: init at 0.1.8
Date: Tue, 06 Aug 2024 17:29:12 +0000
Message-ID: <332770.patch.aa618d13bc52@nixpkgs.nixlore.dev>
In-Reply-To: <332770@nixpkgs.nixlore.dev>
References: <332770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332770/commits/aa618d13bc5264890366f6d9471998691544a8ce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mypermobil/default.nix     | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/mypermobil/default.nix

diff --git a/pkgs/development/python-modules/mypermobil/default.nix b/pkgs/development/python-modules/mypermobil/default.nix
new file mode 100644
index 000000000000..052a9838ead7
--- /dev/null
+++ b/pkgs/development/python-modules/mypermobil/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiocache,
+  aiohttp,
+  aiounittest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mypermobil";
+  version = "0.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Permobil-Software";
+    repo = "mypermobil";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-linnaRyA45EzqeSeNmvIE5gXkHA2F504U1++QBeRa90=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiocache
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "mypermobil" ];
+
+  nativeCheckInputs = [
+    aiounittest
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # requires networking
+    "test_region"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Permobil-Software/mypermobil/releases/tag/v${version}";
+    description = "Python wrapper for the MyPermobil API";
+    homepage = "https://github.com/Permobil-Software/mypermobil";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ccf6fddb9f0..b11f79b74bb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8128,6 +8128,8 @@ self: super: with self; {
 
   myjwt = callPackage ../development/python-modules/myjwt { };
 
+  mypermobil = callPackage ../development/python-modules/mypermobil { };
+
   mypy = callPackage ../development/python-modules/mypy { };
 
   mypy-boto3-builder = callPackage ../development/python-modules/mypy-boto3-builder { };
