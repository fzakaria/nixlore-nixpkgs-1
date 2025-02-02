From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyhomee: init at 1.2.5
Date: Sun, 02 Feb 2025 19:37:22 +0000
Message-ID: <378915.patch.062e6ffec746@nixpkgs.nixlore.dev>
In-Reply-To: <378915@nixpkgs.nixlore.dev>
References: <378915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378915/commits/062e6ffec74679799c7073f45e5bb8d7ebc1cbff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhomee/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyhomee/default.nix

diff --git a/pkgs/development/python-modules/pyhomee/default.nix b/pkgs/development/python-modules/pyhomee/default.nix
new file mode 100644
index 000000000000..ee6feb85e487
--- /dev/null
+++ b/pkgs/development/python-modules/pyhomee/default.nix
@@ -0,0 +1,41 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "pyhomee";
+  version = "1.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Taraman17";
+    repo = "pyHomee";
+    tag = "v${version}";
+    hash = "sha256-cwiV2GvoWeFQ4YrwwHW7ZHk2ZjvBKSAff4xY7+iUpAk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    websockets
+  ];
+
+  pythonImportsCheck = [ "pyHomee" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/Taraman17/pyHomee/blob/${src.tag}/CHANGELOG.md";
+    description = "Python library to interact with homee";
+    homepage = "https://github.com/Taraman17/pyHomee";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbb6c7877c80..4fc088cf9c3c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11941,6 +11941,8 @@ self: super: with self; {
 
   pyhocon = callPackage ../development/python-modules/pyhocon { };
 
+  pyhomee = callPackage ../development/python-modules/pyhomee { };
+
   pyhomematic = callPackage ../development/python-modules/pyhomematic { };
 
   pyhomepilot = callPackage ../development/python-modules/pyhomepilot { };
