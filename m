From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.powerfox: init at 1.1.0
Date: Sun, 05 Jan 2025 18:03:10 +0000
Message-ID: <371207.patch.21fb113b9c8b@nixpkgs.nixlore.dev>
In-Reply-To: <371207@nixpkgs.nixlore.dev>
References: <371207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371207/commits/21fb113b9c8b7cd7641f4b7ac91db31d79fb6d89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asynchronous Python client for the Powerfox devices

https://github.com/klaasnicolaas/python-powerfox
---
 .../python-modules/powerfox/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/powerfox/default.nix

diff --git a/pkgs/development/python-modules/powerfox/default.nix b/pkgs/development/python-modules/powerfox/default.nix
new file mode 100644
index 000000000000..0ca94792b879
--- /dev/null
+++ b/pkgs/development/python-modules/powerfox/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  aiohttp,
+  aresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mashumaro,
+  orjson,
+  poetry-core,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  syrupy,
+  yarl,
+}:
+
+buildPythonPackage rec {
+  pname = "powerfox";
+  version = "1.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "klaasnicolaas";
+    repo = "python-powerfox";
+    tag = "v${version}";
+    hash = "sha256-stHZWGkISsemRUModIlE5CqYVVu3Mdt4ksW5tBewEDo=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+    orjson
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    aresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "powerfox" ];
+
+  meta = {
+    description = "Asynchronous Python client for the Powerfox devices";
+    homepage = "https://github.com/klaasnicolaas/python-powerfox";
+    changelog = "https://github.com/klaasnicolaas/python-powerfox/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abac140b6209..3bb49a7b8711 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10985,6 +10985,8 @@ self: super: with self; {
 
   powerapi = callPackage ../development/python-modules/powerapi { };
 
+  powerfox = callPackage ../development/python-modules/powerfox { };
+
   powerline = callPackage ../development/python-modules/powerline { };
 
   powerline-mem-segment = callPackage ../development/python-modules/powerline-mem-segment { };
