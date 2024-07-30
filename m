From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] python312Packages.glyphtools: disable tests
Date: Tue, 30 Jul 2024 15:07:55 +0000
Message-ID: <331098.patch.2c1f8a951d8a@nixpkgs.nixlore.dev>
In-Reply-To: <331098@nixpkgs.nixlore.dev>
References: <331098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331098/commits/2c1f8a951d8a26bb3f83a21cfe82ec7ebb87435c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup.py test command has been removed. This package had no tests in
the first place, so we reach partiy by import testing the module.
---
 .../development/python-modules/glyphtools/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/glyphtools/default.nix b/pkgs/development/python-modules/glyphtools/default.nix
index c5c407ed9767..814c7a74d037 100644
--- a/pkgs/development/python-modules/glyphtools/default.nix
+++ b/pkgs/development/python-modules/glyphtools/default.nix
@@ -5,7 +5,6 @@
   beziers,
   glyphslib,
   numpy,
-  setuptoolsCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -25,12 +24,10 @@ buildPythonPackage rec {
   ];
 
   # A unit test suite does exist, but it only contains a dummy test that
-  # doesn't test anything. It does import the module though so we still run it.
-  doCheck = true;
-  nativeCheckInputs = [
-    # Upstream apparently prefers the deprecated setuptools 'test' command.
-    setuptoolsCheckHook
-  ];
+  # imports the library.
+  doCheck = false;
+
+  pythonImportsCheck = [ "glyphtools" ];
 
   meta = with lib; {
     description = "Python library for extracting information from font glyphs";
