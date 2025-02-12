From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mako: 1.3.8 -> 1.3.9
Date: Wed, 12 Feb 2025 14:23:00 +0000
Message-ID: <381475.patch.923054211c4a@nixpkgs.nixlore.dev>
In-Reply-To: <381475@nixpkgs.nixlore.dev>
References: <381475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381475/commits/923054211c4a7ca069c89b7283236e7b2f2ae972
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/mako/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mako/default.nix b/pkgs/development/python-modules/mako/default.nix
index 4c2f7ae8c5f3..f2d95cfff5d3 100644
--- a/pkgs/development/python-modules/mako/default.nix
+++ b/pkgs/development/python-modules/mako/default.nix
@@ -1,10 +1,8 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch,
   isPyPy,
 
   # build-system
@@ -25,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "mako";
-  version = "1.3.8";
+  version = "1.3.9";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -34,17 +32,9 @@ buildPythonPackage rec {
     owner = "sqlalchemy";
     repo = "mako";
     tag = "rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-7KttExqHxv//q8ol7eOFIrgRHbQySQTvL7Rd9VooX0Y=";
+    hash = "sha256-BC1PSmMG9KzD+w8tDUW9WXJS25HNsELgwDpkTHYO9j0=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "float-precision.patch";
-      url = "https://github.com/sqlalchemy/mako/commit/188d5431a5c93b937da03e70c4c2c8c42cd9a502.patch";
-      hash = "sha256-/ROS6WkSqYXJsX6o1AejUg/faS3lUAimrRJzS74Bwws=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [ markupsafe ];
