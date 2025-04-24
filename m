From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.getjump: 2.7.2 -> 2.7.3
Date: Thu, 24 Apr 2025 10:18:48 +0000
Message-ID: <401389.patch.099ca6ffbfdf@nixpkgs.nixlore.dev>
In-Reply-To: <401389@nixpkgs.nixlore.dev>
References: <401389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401389/commits/099ca6ffbfdfda6ba93fd3eff9b5c3a25cf90cd2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/eggplants/getjump/releases/tag/v2.7.3
---
 .../python-modules/getjump/default.nix         | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/getjump/default.nix b/pkgs/development/python-modules/getjump/default.nix
index 67ab3fa278ad..a5eb1d8948ef 100644
--- a/pkgs/development/python-modules/getjump/default.nix
+++ b/pkgs/development/python-modules/getjump/default.nix
@@ -4,27 +4,34 @@
   buildPythonPackage,
   fetchPypi,
   pillow,
-  poetry-core,
+  hatchling,
   pythonOlder,
   requests,
   rich,
+  uv-dynamic-versioning,
 }:
 
 buildPythonPackage rec {
   pname = "getjump";
-  version = "2.7.2";
+  version = "2.7.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-fP+qFbMQGB9E8nocoNkXgru4mjONSNw2zeBa4CpDbGw=";
+    hash = "sha256-B0d8a5IcU545zzw+7UzDtm3ACv2hDI4MBOHRPCi1MNQ=";
   };
 
-  pythonRelaxDeps = [ "pillow" ];
+  pythonRelaxDeps = [
+    "pillow"
+    "rich"
+  ];
 
-  build-system = [ poetry-core ];
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
 
   dependencies = [
     beautifulsoup4
@@ -41,6 +48,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Get and save images from jump web viewer";
     homepage = "https://github.com/eggplants/getjump";
+    changelog = "https://github.com/eggplants/getjump/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = [ ];
     mainProgram = "jget";
