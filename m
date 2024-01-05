From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Revert "python3Packages.python-dbusmock: 0.29.1 -> 0.30.0"
Date: Fri, 05 Jan 2024 08:04:49 +0000
Message-ID: <278879.patch.2f4bf203512f@nixpkgs.nixlore.dev>
In-Reply-To: <278879@nixpkgs.nixlore.dev>
References: <278879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278879/commits/2f4bf203512f48ef706993e8409553e45b283fc9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a1b00977718a037079cc434b83761a3f5ee371a2.

Fixes fprintd tests for some reason.
---
 .../python-modules/python-dbusmock/default.nix            | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index 9b0c5a070e7c..7d296d4be06d 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -7,7 +7,6 @@
 , pygobject3
 , bluez
 , networkmanager
-, setuptools
 , setuptools-scm
 , runCommand
 }:
@@ -21,18 +20,17 @@ let
   '';
 in buildPythonPackage rec {
   pname = "python-dbusmock";
-  version = "0.30.0";
-  pyproject = true;
+  version = "0.29.1";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "martinpitt";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-jYlVbxeBXEmKiVvkFGdmChETCKUHllQG53VW4tTa0Tc=";
+    hash = "sha256-sfvVLPTSTXjwyB0a2NyDIONv01FXZ40nHZwwo3oqI90=";
   };
 
   nativeBuildInputs = [
-    setuptools
     setuptools-scm
   ];
 
