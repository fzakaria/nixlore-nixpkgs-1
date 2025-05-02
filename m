From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] sbomnix: use top-level callPackage
Date: Fri, 02 May 2025 15:57:30 +0000
Message-ID: <403659.patch.7efab72ee3a8@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/7efab72ee3a8aba6b5e3531359020e6169b4306d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and migrate to PEP517 python lingo.
---
 pkgs/tools/security/sbomnix/default.nix | 28 ++++++-------------------
 pkgs/top-level/all-packages.nix         |  2 +-
 2 files changed, 7 insertions(+), 23 deletions(-)

diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
index d9a71e4f631d..ef4bdcc774dd 100644
--- a/pkgs/tools/security/sbomnix/default.nix
+++ b/pkgs/tools/security/sbomnix/default.nix
@@ -5,28 +5,11 @@
   grype,
   nix,
   nix-visualize,
-  python,
+  python3,
   vulnix,
-  # python libs
-  beautifulsoup4,
-  colorlog,
-  dfdiskcache,
-  filelock,
-  graphviz,
-  numpy,
-  packageurl-python,
-  packaging,
-  pandas,
-  pyrate-limiter,
-  requests,
-  requests-cache,
-  requests-ratelimiter,
-  reuse,
-  setuptools,
-  tabulate,
 }:
 
-python.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "sbomnix";
   version = "1.7.2";
   pyproject = true;
@@ -49,7 +32,7 @@ python.pkgs.buildPythonApplication rec {
       lib.makeBinPath [
         git
         nix
-        graphviz
+        python3.pkgs.graphviz
         nix-visualize
         vulnix
         grype
@@ -57,9 +40,9 @@ python.pkgs.buildPythonApplication rec {
     }"
   ];
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ python3.pkgs.setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = with python3.pkgs; [
     beautifulsoup4
     colorlog
     dfdiskcache
@@ -78,6 +61,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   pythonImportsCheck = [ "sbomnix" ];
+
   # Tests require network access
   doCheck = false;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aada23abf900..21b25bd6c3a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7647,7 +7647,7 @@ with pkgs;
     buildDocs = false;
   };
 
-  sbomnix = python3.pkgs.callPackage ../tools/security/sbomnix { };
+  sbomnix = callPackage ../tools/security/sbomnix { };
 
   seer = libsForQt5.callPackage ../development/tools/misc/seer { };
 
