From: "ArchercatNEO" <tururu.pompella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyliblo: drop
Date: Fri, 20 Jun 2025 18:57:16 +0000
Message-ID: <418499.patch.8b076d007c06@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499/commits/8b076d007c061c1236079767f07a69947a1367a3
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #389149

Drops pyliblo which hasn't had activity in 10 years and fails to build under python 3.13
Raysession has been removed because of its required dependency on pyliblo.
Carla only has an optional dependency of pyliblo which has been disabled.
Please comment if you know this significantly impacts carla's functionality.

An alternative is to package a fork at https://github.com/gesellkammer/pyliblo3.
This fork seems reputable enough as it backed by Debian, Ubuntu and is mentioned as an alternative in both of the mentioned apps.
---
 pkgs/applications/audio/carla/default.nix     |  1 -
 .../python-modules/pyliblo/default.nix        | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyliblo/default.nix

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 7748d68206e7..487277e26b04 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     with python3Packages;
     [
       rdflib
-      pyliblo
     ]
     ++ lib.optional withFrontend pyqt5;
 
diff --git a/pkgs/development/python-modules/pyliblo/default.nix b/pkgs/development/python-modules/pyliblo/default.nix
deleted file mode 100644
index d5756f745b27..000000000000
--- a/pkgs/development/python-modules/pyliblo/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchurl,
-  isPyPy,
-  liblo,
-  cython_0,
-}:
-
-buildPythonPackage rec {
-  pname = "pyliblo";
-  version = "0.10.0";
-  format = "setuptools";
-  disabled = isPyPy;
-
-  src = fetchurl {
-    url = "http://das.nasophon.de/download/${pname}-${version}.tar.gz";
-    sha256 = "13vry6xhxm7adnbyj28w1kpwrh0kf7nw83cz1yq74wl21faz2rzw";
-  };
-
-  patches = [
-    (fetchurl {
-      url = "https://git.alpinelinux.org/aports/plain/community/py3-pyliblo/py3.11.patch?id=a7e1eca5533657ddd7e37c43e67e8126e3447258";
-      hash = "sha256-4yCWNQaE/9FHGTVuvNEimBNuViWZ9aSJMcpTOP0fnM0=";
-    })
-    # Fix compile error due to  incompatible pointer type 'lo_blob_dataptr'
-    (fetchurl {
-      url = "https://github.com/dsacre/pyliblo/commit/ebbb255d6a73384ec2560047eab236660d4589db.patch?full_index=1";
-      hash = "sha256-ZBAmBxSUT2xgoDVqSjq8TxW2jz3xR/pdCf2O3wMKvls=";
-    })
-  ];
-
-  build-system = [ cython_0 ];
-
-  buildInputs = [ liblo ];
-
-  meta = with lib; {
-    homepage = "https://das.nasophon.de/pyliblo/";
-    description = "Python wrapper for the liblo OSC library";
-    license = licenses.lgpl21Only;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a9f37b53a083..b5b53263e9d3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -558,6 +558,7 @@ mapAliases ({
   pyhiveapi = pyhive-integration; # Added 2025-02-22
   pyhs100 = throw "pyhs100 has been removed in favor of python-kasa."; # added 2024-01-05
   pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
+  pyliblo = throw "pyliblo is unmaintained upstreamed, and removed from nixpkgs"; # added 2025-06-21
   PyLD = pyld; # added 2022-06-22
   pylti = throw "pylti has been removed because it is unmaintained since 2019"; # added 2024-05-21
   pymaging = throw "pymaging has been removed because it has not been maintained for 10 years and has been archived."; # added 2023-11-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b091dda03be..632466835e45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12915,8 +12915,6 @@ self: super: with self; {
 
   pylibjpeg-openjpeg = callPackage ../development/python-modules/pylibjpeg-openjpeg { };
 
-  pyliblo = callPackage ../development/python-modules/pyliblo { };
-
   pylibmc = callPackage ../development/python-modules/pylibmc { };
 
   pylibrespot-java = callPackage ../development/python-modules/pylibrespot-java { };
