From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.reptor: clean-up
Date: Sun, 15 Jun 2025 00:03:14 +0000
Message-ID: <416830.patch.654dfa0da450@nixpkgs.nixlore.dev>
In-Reply-To: <416830@nixpkgs.nixlore.dev>
References: <416830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416830/commits/654dfa0da4501a6592f76b7259b510d9547e4dfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reptor/default.nix         | 22 +++----------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/reptor/default.nix b/pkgs/development/python-modules/reptor/default.nix
index ea4765f0b2ea..12075dfb7ebd 100644
--- a/pkgs/development/python-modules/reptor/default.nix
+++ b/pkgs/development/python-modules/reptor/default.nix
@@ -1,30 +1,24 @@
 {
   lib,
-  asgiref,
   buildPythonPackage,
   certifi,
-  charset-normalizer,
   cvss,
   deepl,
   django,
   fetchFromGitHub,
   gql,
-  idna,
-  markdown-it-py,
-  mdurl,
-  pygments,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   requests,
   rich,
   setuptools,
   sqlparse,
   termcolor,
-  tomli,
   tomli-w,
+  tomli,
   tomlkit,
   urllib3,
+  writableTmpDirAsHomeHook,
   xmltodict,
 }:
 
@@ -33,8 +27,6 @@ buildPythonPackage rec {
   version = "0.31";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "Syslifters";
     repo = "reptor";
@@ -47,23 +39,16 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    asgiref
     certifi
-    charset-normalizer
     cvss
     django
-    idna
-    markdown-it-py
-    mdurl
-    pygments
     pyyaml
     requests
     rich
-    sqlparse
     termcolor
     tomli
-    tomlkit
     tomli-w
+    tomlkit
     urllib3
     xmltodict
   ];
@@ -78,7 +63,6 @@ buildPythonPackage rec {
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export PATH="$PATH:$out/bin";
   '';
 
