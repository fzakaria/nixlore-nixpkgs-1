From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spyder: 6.1.0a1 -> 6.0.5
Date: Thu, 27 Mar 2025 00:29:06 +0000
Message-ID: <393560.patch.d47e8b44a786@nixpkgs.nixlore.dev>
In-Reply-To: <393560@nixpkgs.nixlore.dev>
References: <393560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393560/commits/d47e8b44a78657eb2bd13c6d8f615fcbd4b611cc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/spyder-ide/spyder/blob/master/CHANGELOG.md
---
 pkgs/development/python-modules/spyder/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index df8fa28d2ca4..c3ce634b5bea 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -56,12 +56,12 @@
 
 buildPythonPackage rec {
   pname = "spyder";
-  version = "6.1.0a1";
+  version = "6.0.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Yjii1YUmdWdrrSLe3trAoATJXt2bfjc0JX5CBMVIEq8=";
+    hash = "sha256-yqMVtwCbDdbLVbw9iYmhUQLteF3PeTrlhfXnbft6UZ4=";
   };
 
   patches = [ ./dont-clear-pythonpath.patch ];
@@ -70,6 +70,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "spyder-kernels"
+  ];
+
   dependencies = [
     aiohttp
     asyncssh
