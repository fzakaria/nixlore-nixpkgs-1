From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/96] python313Packages.pyeconet: 0.1.25 -> 0.1.26
Date: Wed, 05 Feb 2025 19:52:04 +0000
Message-ID: <379685.patch.a6b0333acf29@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/a6b0333acf294038bd450b67a931a013d34fdf81
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/w1ll1am23/pyeconet/compare/refs/tags/v0.1.25...v0.1.26

Changelog: https://github.com/w1ll1am23/pyeconet/releases/tag/v0.1.26
---
 .../python-modules/pyeconet/default.nix        | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyeconet/default.nix b/pkgs/development/python-modules/pyeconet/default.nix
index ece39326f7c7..f26cd0f67f64 100644
--- a/pkgs/development/python-modules/pyeconet/default.nix
+++ b/pkgs/development/python-modules/pyeconet/default.nix
@@ -10,23 +10,23 @@
 
 buildPythonPackage rec {
   pname = "pyeconet";
-  version = "0.1.25";
-  format = "pyproject";
+  version = "0.1.26";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "w1ll1am23";
-    repo = pname;
+    repo = "pyeconet";
     tag = "v${version}";
-    hash = "sha256-qbg8QzzT81fmjFeyEgVPXp3QKGOs3oKjTUUUTHIR8OI=";
+    hash = "sha256-3A37/LHCYkqFjbjP3mtO4kRnWZ8NQiFAS67mT2igvqM=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   pythonRelaxDeps = [ "paho-mqtt" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     paho-mqtt
     aiohttp
   ];
@@ -36,11 +36,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyeconet" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python interface to the EcoNet API";
     homepage = "https://github.com/w1ll1am23/pyeconet";
     changelog = "https://github.com/w1ll1am23/pyeconet/releases/tag/${src.tag}";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
