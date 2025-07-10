From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mmengine: explicitly add distutils dep instead of patching
Date: Thu, 10 Jul 2025 09:29:11 +0000
Message-ID: <424002.patch.56c34758244e@nixpkgs.nixlore.dev>
In-Reply-To: <424002@nixpkgs.nixlore.dev>
References: <424002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424002/commits/56c34758244e6b759df9b604b35ce1c985ca3c8b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmengine/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index da6d56052843..a5debed6a138 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -9,6 +9,7 @@
 
   # dependencies
   addict,
+  distutils,
   matplotlib,
   numpy,
   opencv4,
@@ -67,17 +68,13 @@ buildPythonPackage rec {
     + ''
       substituteInPlace tests/test_config/test_lazy.py \
         --replace-fail "import numpy.compat" ""
-
-      substituteInPlace mmengine/utils/dl_utils/collect_env.py \
-        --replace-fail \
-          "from distutils" \
-          "from setuptools._distutils"
     '';
 
   build-system = [ setuptools ];
 
   dependencies = [
     addict
+    distutils
     matplotlib
     numpy
     opencv4
