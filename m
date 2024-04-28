From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.elastic-transport: 8.12.0 -> 8.13.0
Date: Sun, 28 Apr 2024 08:30:28 +0000
Message-ID: <307423.patch.39422c2d5201@nixpkgs.nixlore.dev>
In-Reply-To: <307423@nixpkgs.nixlore.dev>
References: <307423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307423/commits/39422c2d52016b300836e41110b4e00709b5bef8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elastic/elastic-transport-python/compare/refs/tags/v8.12.0...v8.13.0

Changelog: https://github.com/elastic/elastic-transport-python/releases/tag/v8.13.0
---
 .../python-modules/elastic-transport/default.nix     | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
index 2b5095286b7a..8d780a41292b 100644
--- a/pkgs/development/python-modules/elastic-transport/default.nix
+++ b/pkgs/development/python-modules/elastic-transport/default.nix
@@ -4,11 +4,15 @@
 , certifi
 , fetchFromGitHub
 , mock
+, opentelemetry-api
+, opentelemetry-sdk
+, orjson
 , pytest-asyncio
 , pytest-httpserver
 , pytestCheckHook
 , pythonOlder
 , requests
+, respx
 , setuptools
 , trustme
 , urllib3
@@ -16,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "elastic-transport";
-  version = "8.12.0";
+  version = "8.13.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -25,7 +29,7 @@ buildPythonPackage rec {
     owner = "elastic";
     repo = "elastic-transport-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ZLzaCiopdkhpqjzZzv/NT1+f5bHZYuqQvSgM5jeMaqg=";
+    hash = "sha256-KmZCaAbzbfqbPwFuF43ckwgVhZVbPvwjF7uqPKHml9Q=";
   };
 
   postPatch = ''
@@ -45,10 +49,14 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     aiohttp
     mock
+    opentelemetry-api
+    opentelemetry-sdk
+    orjson
     pytest-asyncio
     pytest-httpserver
     pytestCheckHook
     requests
+    respx
     trustme
   ];
 
