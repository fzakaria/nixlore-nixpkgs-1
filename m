From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.quart-cors: 0.7.0 -> 0.8.0
Date: Sun, 05 Jan 2025 01:48:27 +0000
Message-ID: <371036.patch.f201129646a6@nixpkgs.nixlore.dev>
In-Reply-To: <371036@nixpkgs.nixlore.dev>
References: <371036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371036/commits/f201129646a6e9f37d297d65b9c4a51b4791749d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pgjones/quart-cors/blob/refs/tags/0.8.0/CHANGELOG.rst
---
 pkgs/development/python-modules/quart-cors/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/quart-cors/default.nix b/pkgs/development/python-modules/quart-cors/default.nix
index 296a2baaf30f..aca57d8e08f7 100644
--- a/pkgs/development/python-modules/quart-cors/default.nix
+++ b/pkgs/development/python-modules/quart-cors/default.nix
@@ -5,7 +5,7 @@
   pythonOlder,
 
   # build-system
-  poetry-core,
+  pdm-backend,
 
   # propagates
   quart,
@@ -19,17 +19,17 @@
 
 buildPythonPackage rec {
   pname = "quart-cors";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgjones";
     repo = "quart-cors";
     tag = version;
-    hash = "sha256-qUzs0CTZHf3fGADBXPkd3CjZ6dnz1t3cTxflMErvz/k=";
+    hash = "sha256-f+l+j0bjzi5FTwJzdXNyCgh3uT4zldpg22ZOgW1Wub4=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ pdm-backend ];
 
   dependencies = [ quart ] ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
 
