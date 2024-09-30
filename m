From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scikit-optimize: remove
Date: Mon, 30 Sep 2024 14:10:22 +0000
Message-ID: <345515.patch.df193d229ba7@nixpkgs.nixlore.dev>
In-Reply-To: <345515@nixpkgs.nixlore.dev>
References: <345515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345515/commits/df193d229ba71dc576d8cab6269ed1cd7c0376d0
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scikit-optimize has been removed because it is abandoned
https://github.com/scikit-optimize/scikit-optimize
---
 .../python-modules/optuna/default.nix         |  2 -
 .../scikit-optimize/default.nix               | 44 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/scikit-optimize/default.nix

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index dfdca6fe6d94..9e42cac29814 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -27,7 +27,6 @@
   pyyaml,
   redis,
   scikit-learn,
-  scikit-optimize,
   scipy,
   setuptools,
   shap,
@@ -83,7 +82,6 @@ buildPythonPackage rec {
       # pytorch-ignite
       pytorch-lightning
       scikit-learn
-      scikit-optimize
       shap
       tensorflow
       torch
diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
deleted file mode 100644
index bc5beda2b27c..000000000000
--- a/pkgs/development/python-modules/scikit-optimize/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  isPy27,
-  buildPythonPackage,
-  fetchFromGitHub,
-  matplotlib,
-  numpy,
-  scipy,
-  scikit-learn,
-  pyaml,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "scikit-optimize";
-  version = "0.9.0";
-  format = "setuptools";
-  disabled = isPy27;
-
-  src = fetchFromGitHub {
-    owner = "scikit-optimize";
-    repo = "scikit-optimize";
-    rev = "v${version}";
-    sha256 = "0hsq6pmryimxc275yrcy4bv217bx7ma6rz0q6m4138bv4zgq18d1";
-  };
-
-  propagatedBuildInputs = [
-    matplotlib
-    numpy
-    scipy
-    scikit-learn
-    pyaml
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = with lib; {
-    description = "Sequential model-based optimization toolbox";
-    homepage = "https://scikit-optimize.github.io/";
-    license = licenses.bsd3;
-    maintainers = [ ];
-    broken = true; # It will fix by https://github.com/scikit-optimize/scikit-optimize/pull/1123
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 39f52c3dd907..9ee37c81127a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -570,6 +570,7 @@ mapAliases ({
   sapi-python-client = kbcstorage; # added 2022-04-20
   scikitimage = scikit-image; # added 2023-05-14
   scikitlearn = scikit-learn; # added 2021-07-21
+  scikit-optimize = throw "scikit-optimize has been removed because it is abandoned"; # added 2024-09-30
   scikits-samplerate = throw "scikits-samplerate has been removed, it was unsed and unmaintained since 2015"; # added 2024-05-23
   selectors2 = throw "selectors2 has been removed: archived by upstream."; # added 2024-07-27
   selectors34 = throw "selectors34 has been removed: functionality provided by Python itself; archived by upstream."; # added 2021-06-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2830dfafe4b7..13b505734976 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13987,8 +13987,6 @@ self: super: with self; {
 
   scikit-misc = callPackage ../development/python-modules/scikit-misc { };
 
-  scikit-optimize = callPackage ../development/python-modules/scikit-optimize { };
-
   scikit-posthocs = callPackage ../development/python-modules/scikit-posthocs { };
 
   scikit-rf = callPackage ../development/python-modules/scikit-rf { };
