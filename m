From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python312Packages.stestr: 4.1.0 -> 4.2.0
Date: Wed, 30 Apr 2025 22:40:12 +0000
Message-ID: <403165.patch.bd798bc09b43@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165/commits/bd798bc09b430b6aac619c3f1592a31915dc6299
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtreinish/stestr/compare/4.1.0...4.2.0
---
 .../python-modules/stestr/default.nix         | 23 +++++--------------
 .../python-modules/stestr/tests.nix           |  6 -----
 2 files changed, 6 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
index e7914a8f92b8..2697373f7e9c 100644
--- a/pkgs/development/python-modules/stestr/default.nix
+++ b/pkgs/development/python-modules/stestr/default.nix
@@ -4,9 +4,7 @@
   fetchPypi,
   cliff,
   fixtures,
-  future,
-  pbr,
-  setuptools,
+  flit-core,
   subunit,
   testtools,
   tomlkit,
@@ -16,30 +14,21 @@
 
 buildPythonPackage rec {
   pname = "stestr";
-  version = "4.1.0";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-X2HDae7OY8KS0TWZ4SqhWK92hZkGQ/JN1vp/q/406Yo=";
+    hash = "sha256-Rexjny0cw3LjYwYTuT83zynT3+adSdTz+UCNN7Ebwpw=";
   };
 
-  postPatch = ''
-    # only a small portion of the listed packages are actually needed for running the tests
-    # so instead of removing them one by one remove everything
-    rm test-requirements.txt
-  '';
-
-  nativeBuildInputs = [
-    pbr
-    setuptools
+  build-system = [
+    flit-core
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cliff
     fixtures
-    future
-    pbr
     subunit
     testtools
     tomlkit
diff --git a/pkgs/development/python-modules/stestr/tests.nix b/pkgs/development/python-modules/stestr/tests.nix
index 21d1fd2c7a1e..d83533d8a34e 100644
--- a/pkgs/development/python-modules/stestr/tests.nix
+++ b/pkgs/development/python-modules/stestr/tests.nix
@@ -5,12 +5,6 @@ buildPythonPackage {
   inherit (stestr) version src;
   format = "other";
 
-  postPatch = ''
-    # only a small portion of the listed packages are actually needed for running the tests
-    # so instead of removing them one by one remove everything
-    rm test-requirements.txt
-  '';
-
   dontBuild = true;
   dontInstall = true;
   preConfigure = ''
