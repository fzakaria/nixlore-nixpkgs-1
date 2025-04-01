From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.deprecation-alias: 0.3.3 -> 0.4.0
Date: Tue, 01 Apr 2025 12:01:56 +0000
Message-ID: <395156.patch.f7ff12db5f96@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/f7ff12db5f96b61c0ae3723dbc5278ca27db6a7d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/deprecation-alias/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/deprecation-alias/default.nix b/pkgs/development/python-modules/deprecation-alias/default.nix
index 0d97bb0b4413..1bb1c4cb41e1 100644
--- a/pkgs/development/python-modules/deprecation-alias/default.nix
+++ b/pkgs/development/python-modules/deprecation-alias/default.nix
@@ -2,32 +2,28 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  setuptools,
+  hatch-requirements-txt,
   deprecation,
   packaging,
 }:
 buildPythonPackage rec {
   pname = "deprecation-alias";
-  version = "0.3.3";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5zJm1MhmwEAHnXoEf5KsLNRotGCAMkht8f/X7xR+ZRU=";
+    pname = "deprecation_alias";
+    inherit version;
+    hash = "sha256-pY0udEkceDTp0xh4jaYCcvovga64FLQFWkupCgpBdA8=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatch-requirements-txt ];
 
   dependencies = [
     deprecation
     packaging
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
-  '';
-
   meta = {
     description = "A wrapper around ‘deprecation’ providing support for deprecated aliases.";
     homepage = "https://github.com/domdfcoding/deprecation-alias";
