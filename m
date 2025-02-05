From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/96] python313Packages.python-homewizard-energy: 8.1.0 -> 8.3.2
Date: Wed, 05 Feb 2025 19:51:12 +0000
Message-ID: <379685.patch.a146f3899c3e@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/a146f3899c3e77a39ce2b5a47b929df9e3eb6a3b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/homewizard/python-homewizard-energy/releases/tag/v8.1.1
https://github.com/homewizard/python-homewizard-energy/releases/tag/v8.2.0
https://github.com/homewizard/python-homewizard-energy/releases/tag/v8.3.0
https://github.com/homewizard/python-homewizard-energy/releases/tag/v8.3.1
https://github.com/homewizard/python-homewizard-energy/releases/tag/v8.3.2
---
 .../python-homewizard-energy/default.nix               | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 3a287c599c5e..6a66f9fcfaec 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -3,10 +3,13 @@
   aiohttp,
   aresponses,
   async-timeout,
+  awesomeversion,
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
+  mashumaro,
   multidict,
+  orjson,
   poetry-core,
   pytest-asyncio,
   pytest-cov-stub,
@@ -17,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "python-homewizard-energy";
-  version = "8.1.0";
+  version = "8.3.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +29,7 @@ buildPythonPackage rec {
     owner = "DCSBL";
     repo = "python-homewizard-energy";
     tag = "v${version}";
-    hash = "sha256-e1UB9Hegnl4JR1fBQz9/caTeo82LGGQX4qETI0O9OLc=";
+    hash = "sha256-koc82UHwr3TJZAzSX878fEbyRu8vddDLNpNelbnTr/8=";
   };
 
   postPatch = ''
@@ -39,8 +42,11 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     async-timeout
+    awesomeversion
     backoff
+    mashumaro
     multidict
+    orjson
   ];
 
   __darwinAllowLocalNetworking = true;
