From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiohasupervisor: init at 0.1.0b0
Date: Sat, 14 Sep 2024 10:29:33 +0000
Message-ID: <341796.patch.3362c8c58521@nixpkgs.nixlore.dev>
In-Reply-To: <341796@nixpkgs.nixlore.dev>
References: <341796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341796/commits/3362c8c585216b28a60864915b7362bf80f923c8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Client for Home Assistant Supervisor

https://pypi.org/project/aiohasupervisor/
---
 .../aiohasupervisor/default.nix               | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohasupervisor/default.nix

diff --git a/pkgs/development/python-modules/aiohasupervisor/default.nix b/pkgs/development/python-modules/aiohasupervisor/default.nix
new file mode 100644
index 000000000000..89c706c578cf
--- /dev/null
+++ b/pkgs/development/python-modules/aiohasupervisor/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchPypi,
+  mashumaro,
+  orjson,
+  pytest-aiohttp,
+  pytest-cov-stub,
+  pytest-timeout,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  yarl,
+}:
+
+buildPythonPackage rec {
+  pname = "aiohasupervisor";
+  version = "0.1.0b0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ocvNDLZ6h4PincCHhZfKEsIvQH0LScAsY3zrfDsXWHI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools~=68.0.0" "setuptools>=68.0.0" \
+      --replace-fail "wheel~=0.40.0" "wheel>=0.40.0"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+    orjson
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-aiohttp
+    pytest-cov-stub
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  # Import issue, check with next release
+  doCheck = false;
+
+  pythonImportsCheck = [ "aiohasupervisor" ];
+
+  meta = {
+    description = "Client for Home Assistant Supervisor";
+    homepage = "https://pypi.org/project/aiohasupervisor/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1c6cdddf59..cf4361bb8be6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -239,6 +239,8 @@ self: super: with self; {
 
   aioharmony = callPackage ../development/python-modules/aioharmony { };
 
+  aiohasupervisor = callPackage ../development/python-modules/aiohasupervisor { };
+
   aiohomekit = callPackage ../development/python-modules/aiohomekit { };
 
   aiohttp = callPackage ../development/python-modules/aiohttp { };
