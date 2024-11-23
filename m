From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdp: drop
Date: Sat, 23 Nov 2024 11:03:52 +0000
Message-ID: <358393.patch.2a34297308ef@nixpkgs.nixlore.dev>
In-Reply-To: <358393@nixpkgs.nixlore.dev>
References: <358393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358393/commits/2a34297308ef9ef1fb047d5251577391989494e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d1d9e9ba090a85d0004beda97b5e321acc6d326)
---
 .../python-modules/mdp/default.nix            | 68 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mdp/default.nix

diff --git a/pkgs/development/python-modules/mdp/default.nix b/pkgs/development/python-modules/mdp/default.nix
deleted file mode 100644
index 69102cddcd3f..000000000000
--- a/pkgs/development/python-modules/mdp/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  future,
-  joblib,
-  numpy,
-  pytest,
-  pythonOlder,
-  scikit-learn,
-}:
-
-buildPythonPackage rec {
-  pname = "mdp";
-  version = "3.6";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "MDP";
-    inherit version;
-    hash = "sha256-rFKmUsy67RhX/xIJhi8Dv5sG0JOxJgb7QQeH2jqmWg4=";
-  };
-
-  postPatch = ''
-    # https://github.com/mdp-toolkit/mdp-toolkit/issues/92
-    substituteInPlace mdp/utils/routines.py \
-      --replace numx.typeDict numx.sctypeDict
-    substituteInPlace mdp/test/test_NormalizingRecursiveExpansionNode.py \
-      --replace py.test"" "pytest"
-    substituteInPlace mdp/test/test_RecursiveExpansionNode.py \
-      --replace py.test"" "pytest"
-  '';
-
-  propagatedBuildInputs = [
-    future
-    numpy
-  ];
-
-  nativeCheckInputs = [
-    joblib
-    pytest
-    scikit-learn
-  ];
-
-  pythonImportsCheck = [
-    "mdp"
-    "bimdp"
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    pytest --seed 7710873 mdp
-    pytest --seed 7710873 bimdp
-
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    description = "Library for building complex data processing software by combining widely used machine learning algorithms";
-    homepage = "https://mdp-toolkit.github.io/";
-    changelog = "https://github.com/mdp-toolkit/mdp-toolkit/blob/MDP-${version}/CHANGES";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ nico202 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8602eeca2980..2c8541e2a907 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -331,6 +331,7 @@ mapAliases ({
   mask-rcnn = throw "mask-rcnn has been removed as it is unmaintained and its dependency imgaug no longer builds"; # added 2023-07-10
   mac_alias = mac-alias; # added 2024-01-07
   MDP = mdp; # added 2023-02-19
+  mdp = throw "mdp has been removed as it is unmaintained and broken"; # added 2024-11-23
   MechanicalSoup = mechanicalsoup; # added 2021-06-01
   memcached = python-memcached; # added 2022-05-06
   mailman = throw "Please use pkgs.mailman"; # added 2022-04-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b133910a4a85..2b1ee8937623 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7904,8 +7904,6 @@ self: super: with self; {
 
   mdutils = callPackage ../development/python-modules/mdutils { };
 
-  mdp = callPackage ../development/python-modules/mdp { };
-
   mean-average-precision = callPackage ../development/python-modules/mean-average-precision { };
 
   measurement = callPackage ../development/python-modules/measurement { };
