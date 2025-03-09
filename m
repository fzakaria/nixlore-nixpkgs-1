From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.rtslib: fix build
Date: Sun, 09 Mar 2025 03:44:57 +0000
Message-ID: <388358.patch.602ca1bda5c9@nixpkgs.nixlore.dev>
In-Reply-To: <388358@nixpkgs.nixlore.dev>
References: <388358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388358/commits/602ca1bda5c9d288b4fbdf722e552cd68937ad9a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtslib/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rtslib/default.nix b/pkgs/development/python-modules/rtslib/default.nix
index 92011d627778..814e7515b543 100644
--- a/pkgs/development/python-modules/rtslib/default.nix
+++ b/pkgs/development/python-modules/rtslib/default.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  hatchling,
+  hatch-vcs,
   six,
   pyudev,
   pygobject3,
@@ -10,7 +12,7 @@
 buildPythonPackage rec {
   pname = "rtslib";
   version = "2.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
@@ -19,7 +21,12 @@ buildPythonPackage rec {
     hash = "sha256-lBYckQlnvIQ6lSENctYsMhzULi1MJAVUyF06Ul56LzA=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
     six
     pyudev
     pygobject3
