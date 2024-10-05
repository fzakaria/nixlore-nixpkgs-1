From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mapbox: drop
Date: Sat, 05 Oct 2024 01:38:47 +0000
Message-ID: <346567.patch.57a5a4303f53@nixpkgs.nixlore.dev>
In-Reply-To: <346567@nixpkgs.nixlore.dev>
References: <346567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346567/commits/57a5a4303f53562a14747e7b1870a6f0b967cdab
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mapbox/default.nix         | 52 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mapbox/default.nix

diff --git a/pkgs/development/python-modules/mapbox/default.nix b/pkgs/development/python-modules/mapbox/default.nix
deleted file mode 100644
index 80555ea8c008..000000000000
--- a/pkgs/development/python-modules/mapbox/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  boto3,
-  cachecontrol,
-  fetchFromGitHub,
-  iso3166,
-  python-dateutil,
-  requests,
-  responses,
-  polyline,
-  pytestCheckHook,
-  uritemplate,
-}:
-
-buildPythonPackage rec {
-  pname = "mapbox";
-  version = "0.18.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "mapbox";
-    repo = "mapbox-sdk-py";
-    rev = "0.18.0";
-    sha256 = "123wsa4j11ps5pkjgylbmw4gnzh2vi22swgmvy50w26glkszh075";
-  };
-
-  propagatedBuildInputs = [
-    boto3
-    cachecontrol
-    iso3166
-    python-dateutil
-    requests
-    polyline
-    uritemplate
-  ];
-  nativeCheckInputs = [
-    pytestCheckHook
-    responses
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mapbox/mapbox-sdk-py";
-    license = licenses.mit;
-    description = "Mapbox SDK for Python";
-    longDescription = "Low-level client API for Mapbox web services.";
-    maintainers = with maintainers; [ ersin ];
-    # ImportError: cannot import name 'Mapping' from 'collections'
-    # and archived upstreamed
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9ee37c81127a..1d977c4bd520 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -324,6 +324,7 @@ mapAliases ({
   mailman-hyperkitty = throw "Please use pkgs.mailmanPackages.mailman-hyperkitty"; # added 2022-04-29
   mailman-web = throw "Please use pkgs.mailman-web"; # added 2022-04-29
   manticore = throw "manticore has been removed because its dependency wasm no longer builds and is unmaintained"; # added 2023-05-20
+  mapbox = throw "mapbox has been removed because the upstream repository was archived in 2022"; # Added 2024-10-04
   marshmallow-enum = throw "marshmallow-enum has been removed because it was archived in 2022 and had no maintainer"; # added 2024-05-10
   markerlib = throw "markerlib has been removed because it's abandoned since 2013"; # added 2023-05-19
   memory_profiler = memory-profiler; # added 2023-10-09
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78749813f9fe..796b68fc8a0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7619,8 +7619,6 @@ self: super: with self; {
 
   manuf = callPackage ../development/python-modules/manuf { };
 
-  mapbox = callPackage ../development/python-modules/mapbox { };
-
   mapbox-earcut = callPackage ../development/python-modules/mapbox-earcut { };
 
   mapclassify = callPackage ../development/python-modules/mapclassify { };
