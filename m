From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python313Packages.pytest-aiohttp: 1.0.5 -> 1.1.0
Date: Mon, 27 Jan 2025 09:04:00 +0000
Message-ID: <377253.patch.06252e5ec442@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/06252e5ec442039e81e10f75be16eb3c657f1e36
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/pytest-aiohttp/compare/refs/tags/v1.0.5...v1.1.0

Changelog: https://github.com/aio-libs/pytest-aiohttp/blob/refs/tags/v1.1.0/CHANGES.rst
---
 .../python-modules/pytest-aiohttp/default.nix       | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-aiohttp/default.nix b/pkgs/development/python-modules/pytest-aiohttp/default.nix
index c38ff23b6543..5ef7d3de55ae 100644
--- a/pkgs/development/python-modules/pytest-aiohttp/default.nix
+++ b/pkgs/development/python-modules/pytest-aiohttp/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
-  wheel,
   aiohttp,
   pytest,
   pytest-asyncio,
@@ -13,9 +12,8 @@
 
 buildPythonPackage rec {
   pname = "pytest-aiohttp";
-  version = "1.0.5";
-
-  format = "pyproject";
+  version = "1.1.0";
+  pyproject = true;
 
   __darwinAllowLocalNetworking = true;
 
@@ -23,18 +21,17 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "pytest-aiohttp";
     tag = "v${version}";
-    hash = "sha256-UACf0frMTOAgSsXQ0oqROHKR1zn4OfLPhd9MwBK002Y=";
+    hash = "sha256-5xUY3SVaoZzCZE/qfAP4R49HbtBMYj5jMN5viLEzEkM=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     pytest-asyncio
   ];
