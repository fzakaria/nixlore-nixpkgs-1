From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.ohme: rename from ohmepy
Date: Thu, 09 Jan 2025 12:19:52 +0000
Message-ID: <372351.patch.7a14e4369c6b@nixpkgs.nixlore.dev>
In-Reply-To: <372351@nixpkgs.nixlore.dev>
References: <372351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372351/commits/7a14e4369c6bff7e5ad1980eef09fb7b20279ade
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ohme/default.nix           | 40 +++++++++++++++++++
 .../python-modules/ohmepy/default.nix         | 40 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 41 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/development/python-modules/ohme/default.nix
 delete mode 100644 pkgs/development/python-modules/ohmepy/default.nix

diff --git a/pkgs/development/python-modules/ohme/default.nix b/pkgs/development/python-modules/ohme/default.nix
new file mode 100644
index 000000000000..c612dae29933
--- /dev/null
+++ b/pkgs/development/python-modules/ohme/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ohme";
+  version = "1.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "dan-r";
+    repo = "ohmepy";
+    tag = "v${version}";
+    hash = "sha256-hCwaB6YXtNHCNOyjRxDSonBdTpKqX9GmLwFMvrY9UpI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  pythonImportsCheck = [ "ohme" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Module for interacting with the Ohme API";
+    homepage = "https://github.com/dan-r/ohmepy";
+    changelog = "https://github.com/dan-r/ohmepy/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/ohmepy/default.nix b/pkgs/development/python-modules/ohmepy/default.nix
deleted file mode 100644
index 4f2cc535ddeb..000000000000
--- a/pkgs/development/python-modules/ohmepy/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "ohmepy";
-  version = "1.2.3";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "dan-r";
-    repo = "ohmepy";
-    tag = "v${version}";
-    hash = "sha256-hCwaB6YXtNHCNOyjRxDSonBdTpKqX9GmLwFMvrY9UpI=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  pythonImportsCheck = [ "ohme" ];
-
-  # Module has no tests
-  doCheck = false;
-
-  meta = {
-    description = "Module for interacting with the Ohme API";
-    homepage = "https://github.com/dan-r/ohmepy";
-    changelog = "https://github.com/dan-r/ohmepy/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 429aa8ef9f85..cfd9305a2f53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4886,7 +4886,7 @@ self: super: with self; {
 
   oelint-parser = callPackage ../development/python-modules/oelint-parser { };
 
-  ohmepy = callPackage ../development/python-modules/ohmepy { };
+  ohme = callPackage ../development/python-modules/ohme { };
 
   openstep-parser = callPackage ../development/python-modules/openstep-parser { };
 
