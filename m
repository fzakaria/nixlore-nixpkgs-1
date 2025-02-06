From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pydiscovergy: migrate to pytest-cov-stub
Date: Thu, 06 Feb 2025 07:17:49 +0000
Message-ID: <379775.patch.23ce5555f155@nixpkgs.nixlore.dev>
In-Reply-To: <379775@nixpkgs.nixlore.dev>
References: <379775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379775/commits/23ce5555f1551af96a8301ef99d8e65a9d9eb9cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydiscovergy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydiscovergy/default.nix b/pkgs/development/python-modules/pydiscovergy/default.nix
index f6e91a63eed9..3f9a3edf62d7 100644
--- a/pkgs/development/python-modules/pydiscovergy/default.nix
+++ b/pkgs/development/python-modules/pydiscovergy/default.nix
@@ -6,9 +6,10 @@
   httpx,
   mashumaro,
   orjson,
+  poetry-core,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-httpx,
-  poetry-core,
   pytestCheckHook,
   pythonOlder,
   respx,
@@ -29,7 +30,6 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    sed -i '/addopts =/d' pyproject.toml
     substituteInPlace pyproject.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${version}"'
   '';
@@ -45,6 +45,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
     pytest-httpx
     pytestCheckHook
     respx
