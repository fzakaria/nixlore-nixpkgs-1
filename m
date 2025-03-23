From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.meraki: 1.54.0 -> 1.56.0
Date: Sun, 23 Mar 2025 13:34:19 +0000
Message-ID: <392380.patch.e382ff7a43c4@nixpkgs.nixlore.dev>
In-Reply-To: <392380@nixpkgs.nixlore.dev>
References: <392380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392380/commits/e382ff7a43c4d095cb4b0781ceca3adf92a5068e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/meraki/dashboard-api-python/releases/tag/1.56.0
---
 .../python-modules/meraki/default.nix           | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index 6305681ab354..17a851fb60e5 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -3,6 +3,9 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  jinja2,
+  poetry-core,
+  pytest,
   pythonOlder,
   requests,
   setuptools,
@@ -10,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "meraki";
-  version = "1.54.0";
+  version = "1.56.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -19,16 +22,22 @@ buildPythonPackage rec {
     owner = "meraki";
     repo = "dashboard-api-python";
     tag = version;
-    hash = "sha256-eRGVC0M8PtK3UUuECXUXrD5rGnAK04f+3/xVl+2rjAM=";
+    hash = "sha256-OMoi4t7lMQF/fMV/lWg+GwSmKg5cXwiVSROfpZRtXJM=";
   };
 
-  build-system = [
-    setuptools
+  pythonRelaxDeps = [
+    "pytest"
+    "setuptools"
   ];
 
+  build-system = [ poetry-core ];
+
   dependencies = [
     aiohttp
+    jinja2
+    pytest
     requests
+    setuptools
   ];
 
   # All tests require an API key
