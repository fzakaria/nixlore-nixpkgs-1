From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python312Packages.iaqualink: refactor
Date: Sat, 01 Feb 2025 08:21:46 +0000
Message-ID: <378470.patch.9cdb2f11f8fa@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/9cdb2f11f8fa7901237ad0b21a9fe1a1c4cb3bae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to pytest-cov-stub
- add changelog to meta
---
 .../python-modules/iaqualink/default.nix         | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/iaqualink/default.nix b/pkgs/development/python-modules/iaqualink/default.nix
index e436b599d95d..c591c3887e28 100644
--- a/pkgs/development/python-modules/iaqualink/default.nix
+++ b/pkgs/development/python-modules/iaqualink/default.nix
@@ -5,6 +5,7 @@
   hatch-vcs,
   hatchling,
   httpx,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   respx,
@@ -13,7 +14,7 @@
 buildPythonPackage rec {
   pname = "iaqualink";
   version = "0.5.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -24,29 +25,26 @@ buildPythonPackage rec {
     hash = "sha256-ewPP2Xq+ecZGc5kokvLEsRokGqTWlymrzkwk480tapk=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatch-vcs
     hatchling
   ];
 
-  propagatedBuildInputs = [ httpx ] ++ httpx.optional-dependencies.http2;
+  dependencies = [ httpx ] ++ httpx.optional-dependencies.http2;
 
   nativeCheckInputs = [
+    pytest-cov-stub
     pytestCheckHook
     respx
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "pytest --cov-config=pyproject.toml --cov-report=xml --cov-report=term --cov=src --cov=tests" ""
-  '';
-
   pythonImportsCheck = [ "iaqualink" ];
 
   meta = with lib; {
     description = "Python library for Jandy iAqualink";
     homepage = "https://github.com/flz/iaqualink-py";
-    license = with licenses; [ bsd3 ];
+    changelog = "https://github.com/flz/iaqualink-py/releases/tag/v${version}";
+    license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
   };
 }
