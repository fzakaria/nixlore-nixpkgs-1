From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyasn1-modules: 0.4.1 -> 0.4.2
Date: Tue, 01 Apr 2025 21:22:49 +0000
Message-ID: <395302.patch.419d2d6231dc@nixpkgs.nixlore.dev>
In-Reply-To: <395302@nixpkgs.nixlore.dev>
References: <395302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395302/commits/419d2d6231dc569ba605b0ef37d081e6bea269ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyasn1/pyasn1-modules/compare/refs/tags/v0.4.1...v0.4.2

Changelog: https://github.com/pyasn1/pyasn1-modules/releases/tag/v0.4.2
---
 .../python-modules/pyasn1-modules/default.nix    | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyasn1-modules/default.nix b/pkgs/development/python-modules/pyasn1-modules/default.nix
index 32214d54a1a4..ff85c5d6b725 100644
--- a/pkgs/development/python-modules/pyasn1-modules/default.nix
+++ b/pkgs/development/python-modules/pyasn1-modules/default.nix
@@ -2,16 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  setuptools,
   pyasn1,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyasn1-modules";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,18 +19,9 @@ buildPythonPackage rec {
     owner = "pyasn1";
     repo = "pyasn1-modules";
     tag = "v${version}";
-    hash = "sha256-7tCmhADC8LuswonL4QQ01/DD0RzeRLFJrsU49On4fqY=";
+    hash = "sha256-jpMIxQ4BJ7MY3cV276sVJv+3M/MMFKRIoL2m2QJFxRY=";
   };
 
-  patches = [
-    # Stop using pyasn1.compat.octets, https://github.com/pyasn1/pyasn1-modules/pull/22
-    (fetchpatch {
-      name = "pyasn1-compat.patch";
-      url = "https://github.com/pyasn1/pyasn1-modules/commit/079c176eb00ed7352c9696efa12a0577beeecd71.patch";
-      hash = "sha256-k/7P0RnhK57BUFZFFBDyFvroFF9lhonNhD/XXNGoiMk=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [ pyasn1 ];
