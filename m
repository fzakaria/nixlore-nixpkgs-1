From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyditz: nixfmt
Date: Mon, 28 Oct 2024 07:13:20 +0000
Message-ID: <351822.patch.bb90c6ab2ec5@nixpkgs.nixlore.dev>
In-Reply-To: <351822@nixpkgs.nixlore.dev>
References: <351822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351822/commits/bb90c6ab2ec5ecd92cd60f5ff7a9b076c0e32abd
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyditz/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pyditz/package.nix b/pkgs/by-name/py/pyditz/package.nix
index 52c53f115b1a..94bc62492232 100644
--- a/pkgs/by-name/py/pyditz/package.nix
+++ b/pkgs/by-name/py/pyditz/package.nix
@@ -1,4 +1,8 @@
-{ lib, python3Packages, fetchPypi }:
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "pyditz";
@@ -8,10 +12,15 @@ python3Packages.buildPythonApplication rec {
     inherit pname version;
     hash = "sha256-2gNlrpBk4wxKJ1JvsNeoAv2lyGUc2mmQ0Xvn7eiaJVE=";
   };
-  nativeBuildInputs = with python3Packages;[ setuptools-scm ];
-  propagatedBuildInputs = with python3Packages;[ pyyaml six jinja2 cerberus ];
+  nativeBuildInputs = with python3Packages; [ setuptools-scm ];
+  propagatedBuildInputs = with python3Packages; [
+    pyyaml
+    six
+    jinja2
+    cerberus
+  ];
 
-  nativeCheckInputs = with python3Packages;[ unittestCheckHook ];
+  nativeCheckInputs = with python3Packages; [ unittestCheckHook ];
 
   meta = with lib; {
     homepage = "https://pypi.org/project/pyditz/";
