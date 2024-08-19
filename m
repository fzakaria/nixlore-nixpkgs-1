From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysensibo: 1.0.36 -> 1.1.0
Date: Mon, 19 Aug 2024 20:16:07 +0000
Message-ID: <335900.patch.c53b12efdd8f@nixpkgs.nixlore.dev>
In-Reply-To: <335900@nixpkgs.nixlore.dev>
References: <335900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335900/commits/c53b12efdd8f7a26479da427aad5aa12c551d6ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/andrey-git/pysensibo/releases/tag/1.1.0
---
 .../python-modules/pysensibo/default.nix            | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pysensibo/default.nix b/pkgs/development/python-modules/pysensibo/default.nix
index e5ec8d7093c4..7fa1cb40565f 100644
--- a/pkgs/development/python-modules/pysensibo/default.nix
+++ b/pkgs/development/python-modules/pysensibo/default.nix
@@ -3,22 +3,25 @@
   aiohttp,
   buildPythonPackage,
   fetchPypi,
+  poetry-core,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pysensibo";
-  version = "1.0.36";
-  format = "setuptools";
+  version = "1.1.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.11";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-lsHKwFzfkGWuUiZGkt9zwjNDDU7i6gcqcEsi5SQqsSQ=";
+    hash = "sha256-yITcVEBtqH1B+MyhQweOzmdgPgWrueAkczp/UsT4J/4=";
   };
 
-  propagatedBuildInputs = [ aiohttp ];
+  build-system = [ poetry-core ];
+
+  dependencies = [ aiohttp ];
 
   # No tests implemented
   doCheck = false;
