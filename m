From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python312Packages.aiohttp-fast-url-dispatcher: drop
Date: Mon, 12 Aug 2024 21:35:42 +0000
Message-ID: <334241.patch.dfb8bb472c60@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/dfb8bb472c60ed430b118769bf9b26af46f3f01d
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The improvement is included in aiohttp 3.10.0.
---
 .../aiohttp-fast-url-dispatcher/default.nix   | 51 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiohttp-fast-url-dispatcher/default.nix

diff --git a/pkgs/development/python-modules/aiohttp-fast-url-dispatcher/default.nix b/pkgs/development/python-modules/aiohttp-fast-url-dispatcher/default.nix
deleted file mode 100644
index 60cf4e1ee4e8..000000000000
--- a/pkgs/development/python-modules/aiohttp-fast-url-dispatcher/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pytest-asyncio,
-  pytestCheckHook,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "aiohttp-fast-url-dispatcher";
-  version = "0.3.1";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "bdraco";
-    repo = "aiohttp-fast-url-dispatcher";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-RBS17LhbaAOxFYGjmoEyrq2DCEHeZNpkITPDdCd7Jk0=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace " --cov=aiohttp_fast_url_dispatcher --cov-report=term-missing:skip-covered" ""
-  '';
-
-  nativeBuildInputs = [ poetry-core ];
-
-  pythonRelaxDeps = [ "aiohttp" ];
-
-  propagatedBuildInputs = [ aiohttp ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "aiohttp_fast_url_dispatcher" ];
-
-  meta = with lib; {
-    description = "Faster URL dispatcher for aiohttp";
-    homepage = "https://github.com/bdraco/aiohttp-fast-url-dispatcher";
-    changelog = "https://github.com/bdraco/aiohttp-fast-url-dispatcher/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 70d15f316379..ce467ca80a4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -245,8 +245,6 @@ self: super: with self; {
 
   aiohttp-cors = callPackage ../development/python-modules/aiohttp-cors { };
 
-  aiohttp-fast-url-dispatcher = callPackage ../development/python-modules/aiohttp-fast-url-dispatcher { };
-
   aiohttp-fast-zlib = callPackage ../development/python-modules/aiohttp-fast-zlib { };
 
   aiohttp-isal = callPackage ../development/python-modules/aiohttp-isal { };
