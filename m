From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.fst-pso: 1.8.1 -> 1.9.0
Date: Mon, 02 Jun 2025 19:49:21 +0000
Message-ID: <413347.patch.8106b948de8f@nixpkgs.nixlore.dev>
In-Reply-To: <413347@nixpkgs.nixlore.dev>
References: <413347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413347/commits/8106b948de8f95ec19085c40d7c0b3a2c176d737
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aresio/fst-pso/releases/tag/1.9.0
---
 .../python-modules/fst-pso/default.nix          | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/fst-pso/default.nix b/pkgs/development/python-modules/fst-pso/default.nix
index 3096bb743d11..6deb524307de 100644
--- a/pkgs/development/python-modules/fst-pso/default.nix
+++ b/pkgs/development/python-modules/fst-pso/default.nix
@@ -5,21 +5,25 @@
   miniful,
   numpy,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "fst-pso";
-  version = "1.8.1";
-  format = "setuptools";
+  version = "1.9.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-s9FuwnsLTTazWzBq9AwAzQs05eCp4wpx7QJJDolUomo=";
+    pname = "fst_pso";
+    inherit version;
+    hash = "sha256-znf1A/Vcz5ELFGFrpDzdj8O3XEDxpu+mCCb35GfWqN8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     miniful
     numpy
   ];
@@ -32,7 +36,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Fuzzy Self-Tuning PSO global optimization library";
     homepage = "https://github.com/aresio/fst-pso";
-    license = with licenses; [ lgpl3Only ];
+    changelog = "https://github.com/aresio/fst-pso/releases/tag/${version}";
+    license = licenses.lgpl3Only;
     maintainers = with maintainers; [ fab ];
   };
 }
