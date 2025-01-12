From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.keras-applications: remove
Date: Sun, 12 Jan 2025 07:48:31 +0000
Message-ID: <373129.patch.8cf2205b43f0@nixpkgs.nixlore.dev>
In-Reply-To: <373129@nixpkgs.nixlore.dev>
References: <373129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373129/commits/8cf2205b43f0cd87b7b9e81c9d1ae3cb6a768c35
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keras-applications has been removed because it's abandoned since 2022
---
 .../keras-applications/default.nix            | 37 -------------------
 .../python-modules/tensorflow/bin.nix         |  2 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/keras-applications/default.nix

diff --git a/pkgs/development/python-modules/keras-applications/default.nix b/pkgs/development/python-modules/keras-applications/default.nix
deleted file mode 100644
index cdb3beb6a403..000000000000
--- a/pkgs/development/python-modules/keras-applications/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  numpy,
-  h5py,
-}:
-
-buildPythonPackage rec {
-  pname = "keras-applications";
-  version = "1.0.8";
-
-  src = fetchPypi {
-    pname = "Keras_Applications";
-    inherit version;
-    sha256 = "5579f9a12bcde9748f4a12233925a59b93b73ae6947409ff34aa2ba258189fe5";
-  };
-
-  # Cyclic dependency: keras-applications requires keras, which requires keras-applications
-  postPatch = ''
-    sed -i "s/keras>=[^']*//" setup.py
-  '';
-
-  # No tests in PyPI tarball
-  doCheck = false;
-
-  propagatedBuildInputs = [
-    numpy
-    h5py
-  ];
-
-  meta = with lib; {
-    description = "Reference implementations of popular deep learning models";
-    homepage = "https://github.com/keras-team/keras-applications";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index cb709c98b720..43a5a28c96ca 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -29,7 +29,6 @@
   cudaPackages,
   zlib,
   python,
-  keras-applications,
   keras-preprocessing,
   addDriverRunpath,
   astunparse,
@@ -90,7 +89,6 @@ buildPythonPackage rec {
     wrapt
     tensorflow-estimator-bin
     tensorboard
-    keras-applications
     keras-preprocessing
     h5py
   ] ++ lib.optional (!isPy3k) mock;
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 926b83659415..64b4f90cc600 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -324,6 +324,7 @@ mapAliases ({
   Kajiki = kajiki; # added 2023-02-19
   keepkey_agent = keepkey-agent; # added 2024-01-06
   Keras = keras; # added 2021-11-25
+  keras-applications = throw "keras-applications has been removed because it's abandoned since 2022"; # added 2025-01-12
   keyring_24 = throw "keyring_24 has been removed, use keyring instead"; # added 2025-01-01
   ldap = python-ldap; # added 2022-09-16
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39b7f679e2c6..8c493ac5f756 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6943,8 +6943,6 @@ self: super: with self; {
 
   keke = callPackage ../development/python-modules/keke { };
 
-  keras-applications = callPackage ../development/python-modules/keras-applications { };
-
   keras = callPackage ../development/python-modules/keras { };
 
   keras-preprocessing = callPackage ../development/python-modules/keras-preprocessing { };
