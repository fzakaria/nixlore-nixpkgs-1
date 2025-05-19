From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.elvia: init at 0.1.0
Date: Mon, 19 May 2025 14:09:34 +0000
Message-ID: <408733.patch.0a02970734c3@nixpkgs.nixlore.dev>
In-Reply-To: <408733@nixpkgs.nixlore.dev>
References: <408733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408733/commits/0a02970734c3cd55f889d8d0d4a3a5b772628ebe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1fda4b595bfe63d0fd16cd1643afdba779fbd98d)
---
 .../python-modules/elvia/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/elvia/default.nix

diff --git a/pkgs/development/python-modules/elvia/default.nix b/pkgs/development/python-modules/elvia/default.nix
new file mode 100644
index 000000000000..dd4da53f8502
--- /dev/null
+++ b/pkgs/development/python-modules/elvia/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "elvia";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andersem";
+    repo = "elvia-python";
+    tag = "v${version}";
+    hash = "sha256-oGXs+EwEIykkq8KjK7qNnZfLj4ZoKlgkldUiJlAI1gA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "elvia" ];
+
+  meta = {
+    description = "Unofficial API bindings for Elvia's consumer facing APIs";
+    homepage = "https://github.com/andersem/elvia-python";
+    changelog = "https://github.com/andersem/elvia-python/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ uvnikita ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c2f9ce3350c..1be4c6b3162e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4432,6 +4432,8 @@ self: super: with self; {
 
   elmax-api = callPackage ../development/python-modules/elmax-api { };
 
+  elvia = callPackage ../development/python-modules/elvia { };
+
   email-validator = callPackage ../development/python-modules/email-validator { };
 
   emailthreads = callPackage ../development/python-modules/emailthreads { };
