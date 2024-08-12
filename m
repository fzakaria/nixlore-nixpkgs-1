From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] python311Packages.matplotlib-sixel: modernize
Date: Mon, 12 Aug 2024 00:50:11 +0000
Message-ID: <334019.patch.7b60a1f42e07@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/7b60a1f42e074ad78cbbcb1f9087eff62972854c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matplotlib-sixel/default.nix          | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib-sixel/default.nix b/pkgs/development/python-modules/matplotlib-sixel/default.nix
index ac1b1a256370..98da9405ad1b 100644
--- a/pkgs/development/python-modules/matplotlib-sixel/default.nix
+++ b/pkgs/development/python-modules/matplotlib-sixel/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   imagemagick,
   matplotlib,
 }:
@@ -9,18 +10,20 @@
 buildPythonPackage rec {
   pname = "matplotlib-sixel";
   version = "0.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-JXOb1/IacJV8bhDvF+OPs2Yg1tgRDOqwiAQfiSKTlew=";
   };
 
-  propagatedBuildInputs = [ matplotlib ];
+  build-system = [ setuptools ];
+
+  dependencies = [ matplotlib ];
 
   postPatch = ''
     substituteInPlace sixel/sixel.py \
-      --replace 'Popen(["convert",' 'Popen(["${imagemagick}/bin/convert",'
+      --replace-fail 'Popen(["convert",' 'Popen(["${imagemagick}/bin/convert",'
   '';
 
   pythonImportsCheck = [ "sixel" ];
