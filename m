From: "yomaq" <yomaq@bsjm.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] logfire-api: init at 3.6.4
Date: Thu, 27 Feb 2025 04:32:25 +0000
Message-ID: <385468.patch.1a9410d116f5@nixpkgs.nixlore.dev>
In-Reply-To: <385468@nixpkgs.nixlore.dev>
References: <385468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385468/commits/1a9410d116f5797dbc2d475b1fc575fe7c9f5ae5
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logfire-api/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/logfire-api/default.nix

diff --git a/pkgs/development/python-modules/logfire-api/default.nix b/pkgs/development/python-modules/logfire-api/default.nix
new file mode 100644
index 000000000000..ac29cdc0b8a6
--- /dev/null
+++ b/pkgs/development/python-modules/logfire-api/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "logfire-api";
+  version = "3.6.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "logfire";
+    tag = "v${version}";
+    hash = "sha256-otU1ncpg1HYYh/tnrqAdqoETirGJM7BV8HsH9CYxrnU=";
+  };
+
+  sourceRoot = "source/logfire-api";
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [
+    "logfire_api"
+  ];
+
+  meta = {
+    description = "Shim for the Logfire SDK which does nothing unless Logfire is installed";
+    homepage = "https://pypi.org/project/logfire-api/";
+    changelog = "https://github.com/pydantic/logfire/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yomaq ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 958af9668ac3..531c12d47472 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7796,6 +7796,8 @@ self: super: with self; {
 
   logbook = callPackage ../development/python-modules/logbook { };
 
+  logfire-api = callPackage ../development/python-modules/logfire-api { };
+
   logfury = callPackage ../development/python-modules/logfury { };
 
   logging-journald = callPackage ../development/python-modules/logging-journald { };
