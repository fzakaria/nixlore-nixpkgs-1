From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mpris-server: 0.8.1 -> 0.4.2; revert python-updates
Date: Sat, 13 Jan 2024 05:44:06 +0000
Message-ID: <280668.patch.4f8902a71294@nixpkgs.nixlore.dev>
In-Reply-To: <280668@nixpkgs.nixlore.dev>
References: <280668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280668/commits/4f8902a71294581033dca051addd6c8f658e5280
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpris-server version 0.8+ uses python 3.12 typing syntax downgrade to a
version which still supports python 3.11
---
 .../python-modules/mpris-server/default.nix        | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
index e792426491f1..59a668a61e8d 100644
--- a/pkgs/development/python-modules/mpris-server/default.nix
+++ b/pkgs/development/python-modules/mpris-server/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, pythonRelaxDepsHook
 , fetchPypi
 , emoji
 , pydbus
@@ -9,16 +10,19 @@
 }:
 buildPythonPackage rec {
   pname = "mpris-server";
-  version = "0.8.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "mpris_server";
     inherit version;
-    hash = "sha256-dfnFX+u7PhQb4ScHIkRHnGVpCABZhhlw/R+ks63zcec=";
+    hash = "sha256-p3nM80fOMtRmeKvOXuX40Fu9xH8gPgYyneXbUS678fE=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+    setuptools
+  ];
 
   propagatedBuildInputs = [
     emoji
@@ -27,6 +31,10 @@ buildPythonPackage rec {
     unidecode
   ];
 
+  pythonRelaxDeps = [
+    "emoji"
+  ];
+
   pythonImportsCheck = [ "mpris_server" ];
 
   # upstream has no tests
