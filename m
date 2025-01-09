From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.cookidoo-api: init at 0.12.2
Date: Thu, 09 Jan 2025 14:59:24 +0000
Message-ID: <372399.patch.33e6531c28f9@nixpkgs.nixlore.dev>
In-Reply-To: <372399@nixpkgs.nixlore.dev>
References: <372399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372399/commits/33e6531c28f9a614a4633f65e529a98c25453f69
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cookidoo-api/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/cookidoo-api/default.nix

diff --git a/pkgs/development/python-modules/cookidoo-api/default.nix b/pkgs/development/python-modules/cookidoo-api/default.nix
new file mode 100644
index 000000000000..fe230729c517
--- /dev/null
+++ b/pkgs/development/python-modules/cookidoo-api/default.nix
@@ -0,0 +1,49 @@
+{
+  aiofiles,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-dotenv,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "cookidoo-api";
+  version = "0.12.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "miaucl";
+    repo = "cookidoo-api";
+    tag = version;
+    hash = "sha256-7FDnaiq/c3ug96usjgPXtrR5oFb10gDaDokYfApktsk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiofiles
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "cookidoo_api" ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+    python-dotenv
+  ];
+
+  meta = {
+    changelog = "https://github.com/miaucl/cookidoo-api/blob/${src.tag}/CHANGELOG.md";
+    description = "Unofficial package to access Cookidoo";
+    homepage = "https://github.com/miaucl/cookidoo-api";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abec685be849..67ea9838a3a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2642,6 +2642,8 @@ self: super: with self; {
 
   convertertools = callPackage ../development/python-modules/convertertools { };
 
+  cookidoo-api = callPackage ../development/python-modules/cookidoo-api { };
+
   cookiecutter = callPackage ../development/python-modules/cookiecutter { };
 
   cookies = callPackage ../development/python-modules/cookies { };
