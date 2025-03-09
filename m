From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.configshell: fix build
Date: Sun, 09 Mar 2025 04:01:33 +0000
Message-ID: <388363.patch.714a275df27e@nixpkgs.nixlore.dev>
In-Reply-To: <388363@nixpkgs.nixlore.dev>
References: <388363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388363/commits/714a275df27ed48abe0e50ed60ba578e73829f59
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/configshell/default.nix     | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/configshell/default.nix b/pkgs/development/python-modules/configshell/default.nix
index ff65269cb932..df0a5aa19170 100644
--- a/pkgs/development/python-modules/configshell/default.nix
+++ b/pkgs/development/python-modules/configshell/default.nix
@@ -2,15 +2,18 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  pythonOlder,
+  hatchling,
+  hatch-vcs,
   pyparsing,
-  six,
-  urwid,
 }:
 
 buildPythonPackage rec {
   pname = "configshell";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
@@ -19,10 +22,13 @@ buildPythonPackage rec {
     hash = "sha256-lP3WT9ASEj6WiCrurSU/e9FhIaeoQW/n9hi1XZMnV4Q=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
     pyparsing
-    six
-    urwid
   ];
 
   # Module has no tests
