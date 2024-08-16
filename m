From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] fixup! python312Packages.systembridgeconnector: 4.1.2 -> 4.1.5
Date: Fri, 16 Aug 2024 21:58:02 +0000
Message-ID: <335249.patch.2321cc2ee8c0@nixpkgs.nixlore.dev>
In-Reply-To: <335249@nixpkgs.nixlore.dev>
References: <335249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335249/commits/2321cc2ee8c08966825d2b152a5617f71bd22018
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/systembridgeconnector/default.nix         | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index e2c9c94f6a47..221cca321e04 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -29,6 +29,9 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    substituteInPlace requirements_setup.txt \
+      --replace-fail ">=" " #"
+
     substituteInPlace systembridgeconnector/_version.py \
       --replace-fail ", dev=0" ""
   '';
@@ -38,6 +41,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [ "incremental" ];
+
   dependencies = [
     aiohttp
     incremental
