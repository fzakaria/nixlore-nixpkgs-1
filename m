From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] fixup! python312Packages.systembridgemodels: 4.1.0 -> 4.2.4
Date: Fri, 16 Aug 2024 21:58:01 +0000
Message-ID: <335249.patch.d069db026a13@nixpkgs.nixlore.dev>
In-Reply-To: <335249@nixpkgs.nixlore.dev>
References: <335249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335249/commits/d069db026a134711f9afd5dacf414594dc66a054
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/systembridgemodels/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/systembridgemodels/default.nix b/pkgs/development/python-modules/systembridgemodels/default.nix
index bb0459d7fa54..ebb8dcea57ad 100644
--- a/pkgs/development/python-modules/systembridgemodels/default.nix
+++ b/pkgs/development/python-modules/systembridgemodels/default.nix
@@ -24,6 +24,9 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    substituteInPlace requirements_setup.txt \
+      --replace-fail ">=" " #"
+
     substituteInPlace systembridgemodels/_version.py \
       --replace-fail ", dev=0" ""
   '';
@@ -33,6 +36,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [ "incremental" ];
+
   dependencies = [ incremental ];
 
   pythonImportsCheck = [ "systembridgemodels" ];
