From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/96] python312Packages.aiohttp-asyncmdnsresolver: init at 0.0.3
Date: Wed, 05 Feb 2025 19:51:30 +0000
Message-ID: <379685.patch.df1b63548aea@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/df1b63548aea994ca8ea5751ad8835c75db48a16
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to resolve mDNS with aiohttp

https://github.com/aio-libs/aiohttp-asyncmdnsresolver
---
 .../aiohttp-asyncmdnsresolver/default.nix     | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohttp-asyncmdnsresolver/default.nix

diff --git a/pkgs/development/python-modules/aiohttp-asyncmdnsresolver/default.nix b/pkgs/development/python-modules/aiohttp-asyncmdnsresolver/default.nix
new file mode 100644
index 000000000000..0b62e0e4f723
--- /dev/null
+++ b/pkgs/development/python-modules/aiohttp-asyncmdnsresolver/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  aiodns,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  zeroconf,
+}:
+
+buildPythonPackage rec {
+  pname = "aiohttp-asyncmdnsresolver";
+  version = "0.0.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "aio-libs";
+    repo = "aiohttp-asyncmdnsresolver";
+    rev = "v${version}";
+    hash = "sha256-YtBPMhRbilLY0VV1qVIPBYT0w91MbsUo2nbr4ODgCZA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiodns
+    aiohttp
+    zeroconf
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiohttp_asyncmdnsresolver" ];
+
+  meta = {
+    description = "Module to resolve mDNS with aiohttp";
+    homepage = "https://github.com/aio-libs/aiohttp-asyncmdnsresolver";
+    changelog = "https://github.com/aio-libs/aiohttp-asyncmdnsresolver/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e557091f1da..d77f6072b88f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -259,6 +259,8 @@ self: super: with self; {
 
   aiohttp-apispec = callPackage ../development/python-modules/aiohttp-apispec { };
 
+  aiohttp-asyncmdnsresolver = callPackage ../development/python-modules/aiohttp-asyncmdnsresolver { };
+
   aiohttp-basicauth = callPackage ../development/python-modules/aiohttp-basicauth { };
 
   aiohttp-client-cache = callPackage ../development/python-modules/aiohttp-client-cache { };
