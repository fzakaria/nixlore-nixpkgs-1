From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.watergate-local-api: init at 2024.4.1
Date: Thu, 09 Jan 2025 15:10:09 +0000
Message-ID: <372401.patch.5f9f38a57c87@nixpkgs.nixlore.dev>
In-Reply-To: <372401@nixpkgs.nixlore.dev>
References: <372401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372401/commits/5f9f38a57c872b0e2e08fd54abddbd67db0c538b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../watergate-local-api/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/watergate-local-api/default.nix

diff --git a/pkgs/development/python-modules/watergate-local-api/default.nix b/pkgs/development/python-modules/watergate-local-api/default.nix
new file mode 100644
index 000000000000..d8d2d4a2e2bd
--- /dev/null
+++ b/pkgs/development/python-modules/watergate-local-api/default.nix
@@ -0,0 +1,44 @@
+{
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "watergate-local-api";
+  version = "2024.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "watergate-ai";
+    repo = "watergate-local-api-python";
+    tag = version;
+    hash = "sha256-zEbujtXTXjRRzpNdowh7xjBvCxwp7Z1QYRm6ZM8rFR8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "watergate_local_api" ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python package to interact with the Watergate Local API";
+    homepage = "https://github.com/watergate-ai/watergate-local-api-python";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abec685be849..18b1bbbe42cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17920,6 +17920,8 @@ self: super: with self; {
 
   waterfurnace = callPackage ../development/python-modules/waterfurnace { };
 
+  watergate-local-api = callPackage ../development/python-modules/watergate-local-api { };
+
   watermark = callPackage ../development/python-modules/watermark { };
 
   wavedrom = callPackage ../development/python-modules/wavedrom { };
