From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.elasticsearch8: refactor
Date: Wed, 22 May 2024 22:51:03 +0000
Message-ID: <313824.patch.b22d9f589d03@nixpkgs.nixlore.dev>
In-Reply-To: <313824@nixpkgs.nixlore.dev>
References: <313824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313824/commits/b22d9f589d03252a8ca8db4e6820c4f724ef11fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elasticsearch8/default.nix          | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch8/default.nix b/pkgs/development/python-modules/elasticsearch8/default.nix
index 611a1de2f08d..27760df9b8e7 100644
--- a/pkgs/development/python-modules/elasticsearch8/default.nix
+++ b/pkgs/development/python-modules/elasticsearch8/default.nix
@@ -4,15 +4,17 @@
   buildPythonPackage,
   elastic-transport,
   fetchPypi,
+  orjson,
   pythonOlder,
   requests,
+  setuptools,
   urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "elasticsearch8";
   version = "8.13.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -21,12 +23,14 @@ buildPythonPackage rec {
     hash = "sha256-jVi5yYPll7ej8lmDEbvcLCEdBbpMiZUi2n4AORre81E=";
   };
 
-  nativeBuildInputs = [ elastic-transport ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ requests ];
+  dependencies = [ elastic-transport ];
 
   passthru.optional-dependencies = {
     async = [ aiohttp ];
+    requests = [ requests ];
+    orjson = [ orjson ];
   };
 
   # Check is disabled because running them destroy the content of the local cluster!
