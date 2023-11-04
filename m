From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python211Packages.radio-beam: refactor
Date: Sat, 04 Nov 2023 04:12:15 +0000
Message-ID: <265383.patch.097a352b7083@nixpkgs.nixlore.dev>
In-Reply-To: <265383@nixpkgs.nixlore.dev>
References: <265383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265383/commits/097a352b7083fdd7207efbe295ac830b059b3dff
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use SRI hash
- adopt pyproject instead of format
- add pythonImportsCheck
- remove unnecessary meta.platforms
---
 pkgs/development/python-modules/radio-beam/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/radio-beam/default.nix b/pkgs/development/python-modules/radio-beam/default.nix
index ae76098a52e3..7283bdf60b43 100644
--- a/pkgs/development/python-modules/radio-beam/default.nix
+++ b/pkgs/development/python-modules/radio-beam/default.nix
@@ -14,11 +14,11 @@
 buildPythonPackage rec {
   pname = "radio-beam";
   version = "0.3.4";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e032257f1501303873f251c00c74b1188180785c79677fb4443098d517852309";
+    hash = "sha256-4DIlfxUBMDhz8lHADHSxGIGAeFx5Z3+0RDCY1ReFIwk=";
   };
 
   nativeBuildInputs = [
@@ -38,11 +38,14 @@ buildPythonPackage rec {
     pytest-astropy
   ];
 
+  pythonImportsCheck = [
+    "radio_beam"
+  ];
+
   meta = {
     description = "Tools for Beam IO and Manipulation";
     homepage = "http://radio-astro-tools.github.io";
     license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ smaret ];
   };
 }
