From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python313Packages.autobahn: fix broken tests
Date: Mon, 27 Jan 2025 09:03:40 +0000
Message-ID: <377253.patch.5ec79bb353b1@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/5ec79bb353b156716ce83afcffc4054759806cea
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autobahn/default.nix       | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
index aac6c04361d5..9770f8e6e940 100644
--- a/pkgs/development/python-modules/autobahn/default.nix
+++ b/pkgs/development/python-modules/autobahn/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   attrs,
   argon2-cffi,
   cbor2,
@@ -27,7 +28,7 @@
   txaio,
   ujson,
   zope-interface,
-}@args:
+}:
 
 buildPythonPackage rec {
   pname = "autobahn";
@@ -43,6 +44,14 @@ buildPythonPackage rec {
     hash = "sha256-aeTE4a37zr83KZ+v947XikzFrHAhkZ4mj4tXdkQnB84=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # removal of broken pytest-asyncio markers
+      url = "https://github.com/crossbario/autobahn-python/commit/7bc85b34e200640ab98a41cfddb38267f39bc92e.patch";
+      hash = "sha256-JbuYWQhvjlXuHde8Z3ZSJAyrMOdIcE1GOq+Eh2HTz8c=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -73,8 +82,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "autobahn" ];
 
-  optional-dependencies = rec {
-    all = accelerate ++ compress ++ encryption ++ nvx ++ serialization ++ scram ++ twisted ++ ui;
+  optional-dependencies = lib.fix (self: {
+    all =
+      with self;
+      accelerate ++ compress ++ encryption ++ nvx ++ serialization ++ scram ++ twisted ++ ui;
     accelerate = [
       # wsaccel
     ];
@@ -100,11 +111,11 @@ buildPythonPackage rec {
     ];
     twisted = [
       attrs
-      args.twisted
+      twisted
       zope-interface
     ];
     ui = [ pygobject3 ];
-  };
+  });
 
   meta = with lib; {
     changelog = "https://github.com/crossbario/autobahn-python/blob/${src.rev}/docs/changelog.rst";
