From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.geocat-viz: init at 2023.10.0
Date: Sun, 15 Oct 2023 06:02:17 +0000
Message-ID: <261160.patch.8988ef40edf6@nixpkgs.nixlore.dev>
In-Reply-To: <261160@nixpkgs.nixlore.dev>
References: <261160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261160/commits/8988ef40edf60a9943fb52a12170c7b9b1a57c98
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geocat-viz/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/geocat-viz/default.nix

diff --git a/pkgs/development/python-modules/geocat-viz/default.nix b/pkgs/development/python-modules/geocat-viz/default.nix
new file mode 100644
index 000000000000..19a74a7bf5d6
--- /dev/null
+++ b/pkgs/development/python-modules/geocat-viz/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, setuptools
+, numpy
+, xarray
+, matplotlib
+, cartopy
+, pip
+, setuptools-scm
+}:
+
+let
+  pname = "geocat.viz";
+  version = "2023.10.0";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "pyproject";
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IX/c82KGGsNr25FNKF7EqI8GYzv/b45Pqn9csqnfYtU=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    pip
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    xarray
+    matplotlib
+    cartopy
+  ];
+
+  meta = with lib; {
+    description = "The GeoCAT-viz repo contains tools to help plot data, including convenience and plotting functions that are used to facilitate plotting geosciences data with Matplotlib, Cartopy, and possibly other Python ecosystem plotting packages";
+    homepage = "https://github.com/NCAR/geocat-viz";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jfvillablanca ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de7c4271612a..da73cc625935 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4325,6 +4325,8 @@ self: super: with self; {
 
   geocachingapi = callPackage ../development/python-modules/geocachingapi { };
 
+  geocat-viz = callPackage ../development/python-modules/geocat-viz { };
+
   geographiclib = callPackage ../development/python-modules/geographiclib { };
 
   geoip2 = callPackage ../development/python-modules/geoip2 { };
