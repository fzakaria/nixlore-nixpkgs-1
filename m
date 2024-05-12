From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.nanomsg-python: format with nixfmt
Date: Sun, 12 May 2024 12:05:06 +0000
Message-ID: <311046.patch.b69b3c14a632@nixpkgs.nixlore.dev>
In-Reply-To: <311046@nixpkgs.nixlore.dev>
References: <311046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311046/commits/b69b3c14a632ae34fcc579df1d1a20d07d1c73f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nanomsg-python/default.nix | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/nanomsg-python/default.nix b/pkgs/development/python-modules/nanomsg-python/default.nix
index 87593393a6e3..1125b88c0e4e 100644
--- a/pkgs/development/python-modules/nanomsg-python/default.nix
+++ b/pkgs/development/python-modules/nanomsg-python/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, nanomsg
-, setuptools
-, pythonOlder
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nanomsg,
+  setuptools,
+  pythonOlder,
 }:
 
 buildPythonPackage {
@@ -20,20 +21,14 @@ buildPythonPackage {
     hash = "sha256-NHurZWiW/Csp6NyuSV+oD16+L2uPUZWGzb2nWi9b/uE=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  buildInputs = [
-    nanomsg
-  ];
+  buildInputs = [ nanomsg ];
 
   # Tests requires network connections
   doCheck = false;
 
-  pythonImportsCheck = [
-    "nanomsg"
-  ];
+  pythonImportsCheck = [ "nanomsg" ];
 
   meta = with lib; {
     description = "Bindings for nanomsg";
