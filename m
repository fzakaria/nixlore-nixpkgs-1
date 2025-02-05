From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/96] python313Packages.total-connect-client: 2024.12.1 -> 2025.1.4
Date: Wed, 05 Feb 2025 19:51:24 +0000
Message-ID: <379685.patch.9f6583252bc4@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/9f6583252bc4d228d6080c8c12f7e9ffe3bb1a36
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/craigjmidwinter/total-connect-client/releases/tag/2025.1.4
---
 .../total-connect-client/default.nix          | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/total-connect-client/default.nix b/pkgs/development/python-modules/total-connect-client/default.nix
index f8b86f028e10..79c1d1860437 100644
--- a/pkgs/development/python-modules/total-connect-client/default.nix
+++ b/pkgs/development/python-modules/total-connect-client/default.nix
@@ -2,15 +2,18 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pycryptodome,
+  pyjwt,
   pytestCheckHook,
   pythonOlder,
+  requests-mock,
   setuptools,
   zeep,
 }:
 
 buildPythonPackage rec {
   pname = "total-connect-client";
-  version = "2024.12.1";
+  version = "2025.1.4";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -19,14 +22,23 @@ buildPythonPackage rec {
     owner = "craigjmidwinter";
     repo = "total-connect-client";
     tag = version;
-    hash = "sha256-FcPm2Nc6pUGC86K3GLAiQRot0JXYqoZh19dXMCl99eI=";
+    hash = "sha256-zzSYi/qhHmugH30bnYHK9lCBVN5wuv6n9rvaZC/sIag=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ zeep ];
+  pythonRelaxDeps = [ "pycryptodome" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  dependencies = [
+    pycryptodome
+    pyjwt
+    zeep
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
 
   pythonImportsCheck = [ "total_connect_client" ];
 
