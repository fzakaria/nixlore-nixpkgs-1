From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gython3Packages.tilestache: drop
Date: Sun, 23 Mar 2025 00:45:17 +0000
Message-ID: <392235.patch.2cc5727af97b@nixpkgs.nixlore.dev>
In-Reply-To: <392235@nixpkgs.nixlore.dev>
References: <392235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392235/commits/2cc5727af97baace4f04f5915ba6e245b9b5a081
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tilestache is supposedly Python3 compatible but
was marked as disabled for everything except Python27.
Because of this, I'd rather move to remove it, and the package may be
readded should interest renew itself.
---
 .../python-modules/tilestache/default.nix     | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tilestache/default.nix

diff --git a/pkgs/development/python-modules/tilestache/default.nix b/pkgs/development/python-modules/tilestache/default.nix
deleted file mode 100644
index 23fe0e26ea7c..000000000000
--- a/pkgs/development/python-modules/tilestache/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  modestmaps,
-  pillow,
-  pycairo,
-  python-mapnik,
-  simplejson,
-  werkzeug,
-  isPy27,
-}:
-
-buildPythonPackage rec {
-  pname = "tilestache";
-  version = "1.51.14";
-  format = "setuptools";
-  disabled = !isPy27;
-
-  src = fetchPypi {
-    pname = "TileStache";
-    inherit version;
-    sha256 = "1qjrabl6qr7i6yj6v647ck92abcyklb0vmb6h6kj7x8v2cj5xbvk";
-  };
-
-  propagatedBuildInputs = [
-    modestmaps
-    pillow
-    pycairo
-    python-mapnik
-    simplejson
-    werkzeug
-  ];
-
-  meta = with lib; {
-    description = "Tile server for rendered geographic data";
-    homepage = "http://tilestache.org";
-    license = licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 24b863a2a611..643b45e33527 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -710,6 +710,7 @@ mapAliases ({
   tensorflow-estimator_2 = tensorflow-estimator; # added 2021-11-25
   tensorflow-tensorboard = tensorboard; # added 2022-03-06
   tensorflow-tensorboard_2 = tensorflow-tensorboard; # added 2021-11-25
+  tilestache = throw "tilestache is unmaintained and Python3 compatibility is unknown"; # Added 2025-03-23
   Theano = theano; # added 2023-02-19
   TheanoWithCuda = theanoWithCuda; # added 2023-02-19
   TheanoWithoutCuda = theanoWithoutCuda; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b5796e83ff9..31f281d266cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16666,8 +16666,6 @@ self: super: with self; {
 
   tiler = callPackage ../development/python-modules/tiler { };
 
-  tilestache = callPackage ../development/python-modules/tilestache { };
-
   tilt-ble = callPackage ../development/python-modules/tilt-ble { };
 
   timeago = callPackage ../development/python-modules/timeago { };
