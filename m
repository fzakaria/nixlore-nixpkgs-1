From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.elasticsearch8: 8.14.0 -> 8.15.0
Date: Fri, 16 Aug 2024 22:28:31 +0000
Message-ID: <335257.patch.59c62179b8e8@nixpkgs.nixlore.dev>
In-Reply-To: <335257@nixpkgs.nixlore.dev>
References: <335257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335257/commits/59c62179b8e883855d0e2b6fcc1218fede1c6c79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elastic/elasticsearch-py/releases/tag/v8.15.0
---
 .../development/python-modules/elasticsearch8/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch8/default.nix b/pkgs/development/python-modules/elasticsearch8/default.nix
index 3d3594ae4b34..eb724943e371 100644
--- a/pkgs/development/python-modules/elasticsearch8/default.nix
+++ b/pkgs/development/python-modules/elasticsearch8/default.nix
@@ -7,22 +7,22 @@
   orjson,
   pythonOlder,
   requests,
-  setuptools,
+  hatchling,
 }:
 
 buildPythonPackage rec {
   pname = "elasticsearch8";
-  version = "8.14.0";
+  version = "8.15.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JiiJSjdWAocHvQ9RCGTUJD05hoSE23LYxvzMlELJUfM=";
+    hash = "sha256-aCfnQ2km5fkHVifj0Lb5+jG3FRx3nbrUA1SiW14zEY0=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [ elastic-transport ];
 
