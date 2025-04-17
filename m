From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.esphome-dashboard-api: 1.2.3 -> 1.3.0
Date: Thu, 17 Apr 2025 23:47:15 +0000
Message-ID: <399619.patch.afb9dd4158d3@nixpkgs.nixlore.dev>
In-Reply-To: <399619@nixpkgs.nixlore.dev>
References: <399619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399619/commits/afb9dd4158d3a2fb8e8b975cd713b666fedc5621
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/dashboard-api/releases/tag/1.3.0
---
 .../esphome-dashboard-api/default.nix         | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/esphome-dashboard-api/default.nix b/pkgs/development/python-modules/esphome-dashboard-api/default.nix
index dd2f3e3c8295..48b7b31db203 100644
--- a/pkgs/development/python-modules/esphome-dashboard-api/default.nix
+++ b/pkgs/development/python-modules/esphome-dashboard-api/default.nix
@@ -3,35 +3,29 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
   aiohttp,
+  orjson,
 }:
 
 buildPythonPackage rec {
   pname = "esphome-dashboard-api";
-  version = "1.2.3";
-  format = "pyproject";
+  version = "1.3.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "dashboard-api";
     tag = version;
-    hash = "sha256-RFfS0xzRXoM6ETXmviiMPxffPzspjTqpkvHOlTJXN9g=";
+    hash = "sha256-b3PnMzlA9N8NH6R5ed6wf5QF45i887iQk2QgH7e755k=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "setuptools~=65.6" "setuptools" \
-      --replace "wheel~=0.37.1" "wheel"
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    setuptools
-    wheel
+  dependencies = [
+    aiohttp
+    orjson
   ];
 
-  propagatedBuildInputs = [ aiohttp ];
-
   doCheck = false; # no tests
 
   pythonImportsCheck = [ "esphome_dashboard_api" ];
