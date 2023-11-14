From: "Hariom Narang" <hariom.2711@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Package.nose-cov: removed because outdated
Date: Tue, 14 Nov 2023 17:50:08 +0000
Message-ID: <267495.patch.caeffae40a04@nixpkgs.nixlore.dev>
In-Reply-To: <267495@nixpkgs.nixlore.dev>
References: <267495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267495/commits/caeffae40a04926f57349c0a7d13916d0b4c31a3
X-GitHub-Login: narang99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cov-core/default.nix       |  2 +-
 .../python-modules/nose-cov/default.nix       | 21 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 2 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/nose-cov/default.nix

diff --git a/pkgs/development/python-modules/cov-core/default.nix b/pkgs/development/python-modules/cov-core/default.nix
index 6a4610fc447c..73a690410036 100644
--- a/pkgs/development/python-modules/cov-core/default.nix
+++ b/pkgs/development/python-modules/cov-core/default.nix
@@ -13,6 +13,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ coverage ];
 
   meta = with lib; {
-    description = "Plugin core for use by pytest-cov, nose-cov and nose2-cov";
+    description = "Plugin core for use by pytest-cov and nose2-cov";
   };
 }
diff --git a/pkgs/development/python-modules/nose-cov/default.nix b/pkgs/development/python-modules/nose-cov/default.nix
deleted file mode 100644
index c9bc139c77bf..000000000000
--- a/pkgs/development/python-modules/nose-cov/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ buildPythonPackage, fetchPypi, lib, nose, covCore }:
-
-buildPythonPackage rec {
-  pname = "nose-cov";
-  version = "1.6";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "04j4fw01bv648gimqqj4z88606lcczbm1k326agcc74gb4sh7v4b";
-  };
-
-  propagatedBuildInputs = [ nose covCore ];
-
-  meta = with lib; {
-    homepage = "https://pypi.org/project/nose-cov/";
-    license = licenses.mit;
-    description = "This plugin produces coverage reports. It also supports coverage of subprocesses.";
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4cced0da0d14..04fa37576f30 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -253,6 +253,7 @@ mapAliases ({
   net2grid = gridnet; # add 2022-04-22
   nghttp2 = throw "in 1.52.0 removed deprecated python bindings."; # added 2023-06-08
   ninja-python = ninja; # add 2022-08-03
+  nose-cov = throw "nose-cov has been removed because it was outdated"; # added 2023-12-10
   nose-cover3 = throw "nose-cover3 has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-02-16
   nose_progressive = throw "nose_progressive has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; #added 2023-02-21
   notifymuch = throw "notifymuch has been promoted to a top-level attribute"; # added 2022-10-02
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6929933a5089..6539b255c145 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8318,8 +8318,6 @@ self: super: with self; {
 
   nose3 = callPackage ../development/python-modules/nose3 { };
 
-  nose-cov = callPackage ../development/python-modules/nose-cov { };
-
   nose-cprof = callPackage ../development/python-modules/nose-cprof { };
 
   nose-exclude = callPackage ../development/python-modules/nose-exclude { };
