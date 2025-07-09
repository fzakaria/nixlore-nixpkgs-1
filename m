From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytraccar: 2.1.1 -> 3.0.0
Date: Wed, 09 Jul 2025 21:12:22 +0000
Message-ID: <423893.patch.8232ecf4022f@nixpkgs.nixlore.dev>
In-Reply-To: <423893@nixpkgs.nixlore.dev>
References: <423893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423893/commits/8232ecf4022fb55986d1d51fae879296329cc299
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ludeeus/pytraccar/compare/refs/tags/2.1.1...refs/tags/3.0.0

Changelog: https://github.com/ludeeus/pytraccar/releases/tag/3.0.0
---
 .../python-modules/pytraccar/default.nix      | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pytraccar/default.nix b/pkgs/development/python-modules/pytraccar/default.nix
index effdc94a8ec7..82555fdbbbf6 100644
--- a/pkgs/development/python-modules/pytraccar/default.nix
+++ b/pkgs/development/python-modules/pytraccar/default.nix
@@ -11,44 +11,39 @@
 
 buildPythonPackage rec {
   pname = "pytraccar";
-  version = "2.1.1";
+  version = "3.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
+  disabled = pythonOlder "3.13";
 
   src = fetchFromGitHub {
     owner = "ludeeus";
     repo = "pytraccar";
     tag = version;
-    hash = "sha256-WTRqYw66iD4bbb1aWJfBI67+DtE1FE4oiuUKpfVqypE=";
+    hash = "sha256-DtxZCvLuvQpbu/1lIXz2BVbACt5Q1N2txVMyqwd4d9A=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  postPatch = ''
+    # Upstream doesn't set version in the repo
+    substituteInPlace pyproject.toml \
+      --replace 'version = "0"' 'version = "${version}"'
+  '';
 
-  propagatedBuildInputs = [ aiohttp ];
+  build-system = [ poetry-core ];
 
-  # https://github.com/ludeeus/pytraccar/issues/31
-  doCheck = lib.versionOlder aiohttp.version "3.9.0";
+  dependencies = [ aiohttp ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
   ];
 
-  pytestFlagsArray = [ "--asyncio-mode=auto" ];
-
-  postPatch = ''
-    # Upstream doesn't set version in the repo
-    substituteInPlace pyproject.toml \
-      --replace 'version = "0"' 'version = "${version}"'
-  '';
-
   pythonImportsCheck = [ "pytraccar" ];
 
   meta = with lib; {
     description = "Python library to handle device information from Traccar";
     homepage = "https://github.com/ludeeus/pytraccar";
-    changelog = "https://github.com/ludeeus/pytraccar/releases/tag/${version}";
+    changelog = "https://github.com/ludeeus/pytraccar/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
