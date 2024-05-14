From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.requirements-detector: mark as broken
Date: Tue, 14 May 2024 15:01:39 +0000
Message-ID: <311679.patch.5f6fe961b9f7@nixpkgs.nixlore.dev>
In-Reply-To: <311679@nixpkgs.nixlore.dev>
References: <311679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311679/commits/5f6fe961b9f7fd8831ff77ee41ee73e024844aef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module doesn't work with astroid >= 3.0

https://github.com/landscapeio/requirements-detector/issues/48
---
 .../python-modules/requirements-detector/default.nix  | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/requirements-detector/default.nix b/pkgs/development/python-modules/requirements-detector/default.nix
index ee5df7c6f4ad..164500d3e218 100644
--- a/pkgs/development/python-modules/requirements-detector/default.nix
+++ b/pkgs/development/python-modules/requirements-detector/default.nix
@@ -7,7 +7,6 @@
 , semver
 , pytestCheckHook
 , pythonOlder
-, pythonRelaxDepsHook
 , toml
 }:
 
@@ -25,18 +24,10 @@ buildPythonPackage rec {
     hash = "sha256-qmrHFQRypBJOI1N6W/Dtc5ss9JGqoPhFlbqrLHcb6vc=";
   };
 
-  pythonRelaxDeps = [
-    "astroid"
-  ];
-
   build-system = [
     poetry-core
   ];
 
-  nativeBuildInputs = [
-    pythonRelaxDepsHook
-  ];
-
   dependencies = [
     astroid
     packaging
@@ -59,5 +50,7 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ kamadorueda ];
     mainProgram = "detect-requirements";
+    # https://github.com/landscapeio/requirements-detector/issues/48
+    broken = versionAtLeast astroid.version "3";
   };
 }
