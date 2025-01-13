From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.yahooweather: remove
Date: Mon, 13 Jan 2025 09:54:14 +0000
Message-ID: <373401.patch.35102ae16360@nixpkgs.nixlore.dev>
In-Reply-To: <373401@nixpkgs.nixlore.dev>
References: <373401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373401/commits/35102ae16360b9e632534631ce3cdeb9234f6bee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yahooweather/default.nix   | 29 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/yahooweather/default.nix

diff --git a/pkgs/development/python-modules/yahooweather/default.nix b/pkgs/development/python-modules/yahooweather/default.nix
deleted file mode 100644
index 1b183d0e8aca..000000000000
--- a/pkgs/development/python-modules/yahooweather/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  isPy3k,
-}:
-
-buildPythonPackage rec {
-  pname = "yahooweather";
-  version = "0.10";
-  format = "setuptools";
-
-  disabled = !isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0bsxmngkpzvqm50i2cnxjzhpbdhb8s10ly8h5q08696cjihqdkpa";
-  };
-
-  # Tests require network access
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Provide an interface to the Yahoo! Weather RSS feed";
-    homepage = "https://github.com/pvizeli/yahooweather";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 926b83659415..508dc6aa6bd6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -735,6 +735,7 @@ mapAliases ({
   xarray-datatree = throw "Datatree has been merged upstream into pydata/xarray, and released as of xarray version 2024.10.0."; # added 2024-11-02
   xenomapper = throw "xenomapper was moved to pkgs.xenomapper"; # added 2021-12-31
   XlsxWriter = xlsxwriter; # added 2023-02-19
+  yahooweather = throw "yahooweather has been removed because it is no longer maintained"; # added 2025-01-13
   xsser = "xsser has been removed because it was unmaintained and relies on a archived project"; # added 2024-07-27
   Yapsy = yapsy; # added 2023-02-19
   yanc  = throw "yanc has been removed because it relies on nose"; # added 2024-07-27
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0aa9e2fd929e..3b5d13320d88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18298,8 +18298,6 @@ self: super: with self; {
 
   yabadaba = callPackage ../development/python-modules/yabadaba { };
 
-  yahooweather = callPackage ../development/python-modules/yahooweather { };
-
   yalesmartalarmclient = callPackage ../development/python-modules/yalesmartalarmclient { };
 
   yalexs = callPackage ../development/python-modules/yalexs { };
