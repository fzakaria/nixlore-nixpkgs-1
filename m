From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/96] python313Packages.bring-api: 0.9.1 -> 1.0.0
Date: Wed, 05 Feb 2025 19:50:52 +0000
Message-ID: <379685.patch.6b6a891ad37e@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/6b6a891ad37e0f59a57f5f02e8de6cfd769560e6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/miaucl/bring-api/blob/1.0.0/CHANGELOG.md
---
 .../python-modules/bring-api/default.nix       | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bring-api/default.nix b/pkgs/development/python-modules/bring-api/default.nix
index 9620b4e78bfc..35fbe563032a 100644
--- a/pkgs/development/python-modules/bring-api/default.nix
+++ b/pkgs/development/python-modules/bring-api/default.nix
@@ -4,16 +4,20 @@
   aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
+  mashumaro,
+  orjson,
   pytest-asyncio,
   pytestCheckHook,
   python-dotenv,
   pythonOlder,
   setuptools,
+  syrupy,
+  yarl,
 }:
 
 buildPythonPackage rec {
   pname = "bring-api";
-  version = "0.9.1";
+  version = "1.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -22,18 +26,26 @@ buildPythonPackage rec {
     owner = "miaucl";
     repo = "bring-api";
     tag = version;
-    hash = "sha256-wPplw1yYJ5xR2CzhDXXjhMFJ7swGf2AARI4a1kE8MRw=";
+    hash = "sha256-1K8CijA2cSyofH/qanOsDRLqnQZyBTqsnrUtvZYBS2c=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ aiohttp ];
+  dependencies = [
+    # https://github.com/miaucl/bring-api/blob/1.0.0/requirements.txt
+    # pyproject.toml is out of sync
+    aiohttp
+    yarl
+    mashumaro
+    orjson
+  ];
 
   nativeCheckInputs = [
     aioresponses
     pytest-asyncio
     pytestCheckHook
     python-dotenv
+    syrupy
   ];
 
   pythonImportsCheck = [ "bring_api" ];
