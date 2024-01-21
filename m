From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.flet-runtime: relax httpx version constraint
Date: Sun, 21 Jan 2024 01:23:21 +0000
Message-ID: <282455.patch.de3f6321d2b0@nixpkgs.nixlore.dev>
In-Reply-To: <282455@nixpkgs.nixlore.dev>
References: <282455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282455/commits/de3f6321d2b0986362240046d4b163407fdec2c4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flet-runtime/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flet-runtime/default.nix b/pkgs/development/python-modules/flet-runtime/default.nix
index 21c5934f8c4b..9ede80742df1 100644
--- a/pkgs/development/python-modules/flet-runtime/default.nix
+++ b/pkgs/development/python-modules/flet-runtime/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , poetry-core
+, pythonRelaxDepsHook
 , flet-core
 , httpx
 , oauthlib
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "flet-runtime";
   version = "0.18.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "flet_runtime";
@@ -20,6 +21,11 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "httpx"
   ];
 
   propagatedBuildInputs = [
