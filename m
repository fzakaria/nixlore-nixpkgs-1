From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.ethtool: rename from python-ethtool
Date: Tue, 23 Jul 2024 14:44:26 +0000
Message-ID: <329424.patch.78b9e2d78f03@nixpkgs.nixlore.dev>
In-Reply-To: <329424@nixpkgs.nixlore.dev>
References: <329424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329424/commits/78b9e2d78f03f20285dd247ee72d3508004ec1a1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ethtool/default.nix        | 35 +++++++++++++++++++
 .../python-modules/python-ethtool/default.nix | 35 -------------------
 pkgs/os-specific/linux/tuna/default.nix       |  4 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +--
 5 files changed, 40 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/development/python-modules/ethtool/default.nix
 delete mode 100644 pkgs/development/python-modules/python-ethtool/default.nix

diff --git a/pkgs/development/python-modules/ethtool/default.nix b/pkgs/development/python-modules/ethtool/default.nix
new file mode 100644
index 000000000000..2b64672a264d
--- /dev/null
+++ b/pkgs/development/python-modules/ethtool/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pkg-config,
+  libnl,
+  nettools,
+}:
+
+buildPythonPackage rec {
+  pname = "ethtool";
+  version = "0.15";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "fedora-python";
+    repo = "python-ethtool";
+    rev = "v${version}";
+    sha256 = "0arkcfq64a4fl88vjjsx4gd3mhcpa7mpq6sblpkgs4k4m9mccz6i";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/parse_ifconfig.py --replace "Popen('ifconfig'," "Popen('${nettools}/bin/ifconfig',"
+  '';
+
+  buildInputs = [ libnl ];
+  nativeBuildInputs = [ pkg-config ];
+  pythonImportsCheck = [ "ethtool" ];
+
+  meta = with lib; {
+    description = "Python bindings for the ethtool kernel interface";
+    homepage = "https://github.com/fedora-python/python-ethtool";
+    license = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/python-ethtool/default.nix b/pkgs/development/python-modules/python-ethtool/default.nix
deleted file mode 100644
index b140db8c9f22..000000000000
--- a/pkgs/development/python-modules/python-ethtool/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pkg-config,
-  libnl,
-  nettools,
-}:
-
-buildPythonPackage rec {
-  pname = "python-ethtool";
-  version = "0.15";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "fedora-python";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0arkcfq64a4fl88vjjsx4gd3mhcpa7mpq6sblpkgs4k4m9mccz6i";
-  };
-
-  postPatch = ''
-    substituteInPlace tests/parse_ifconfig.py --replace "Popen('ifconfig'," "Popen('${nettools}/bin/ifconfig',"
-  '';
-
-  buildInputs = [ libnl ];
-  nativeBuildInputs = [ pkg-config ];
-  pythonImportsCheck = [ "ethtool" ];
-
-  meta = with lib; {
-    description = "Python bindings for the ethtool kernel interface";
-    homepage = "https://github.com/fedora-python/python-ethtool";
-    license = licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/os-specific/linux/tuna/default.nix b/pkgs/os-specific/linux/tuna/default.nix
index a75e9ec4f6a1..3e326eed8489 100644
--- a/pkgs/os-specific/linux/tuna/default.nix
+++ b/pkgs/os-specific/linux/tuna/default.nix
@@ -6,7 +6,7 @@
 , gobject-introspection
 , gtk3
 , python-linux-procfs
-, python-ethtool
+, ethtool
 , wrapGAppsHook3
 }:
 
@@ -38,7 +38,7 @@ buildPythonApplication rec {
     wrapGAppsHook3
   ];
 
-  propagatedBuildInputs = [ pygobject3 python-linux-procfs python-ethtool ];
+  propagatedBuildInputs = [ pygobject3 python-linux-procfs ethtool ];
 
   postInstall = ''
     mkdir -p $out/share/tuna
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8824c33ed1a4..1798f32356a7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -406,6 +406,7 @@ mapAliases ({
   PyMVGLive = pymvglive; # added 2023-02-19
   pymyq = python-myq; # added 2023-10-20
   pynose = throw "pynose was removed, because it violates the license of nose, by redistributing modified LGPL code under MIT.";
+  python-ethtool = ethtool; # added 2024-07-23
   python-myq = throw "python-myq has been removed, as the service provider has decided to block its API requests"; # added 2023-12-07
   pyqt4 = throw "pyqt4 has been removed, because it depended on the long EOL qt4"; # added 2022-06-09
   pyqt5_sip = pyqt5-sip; # added 2024-01-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6400d36b332..8e02e17c4c90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4000,6 +4000,8 @@ self: super: with self; {
 
   eth-utils = callPackage ../development/python-modules/eth-utils { };
 
+  ethtool = callPackage ../development/python-modules/ethtool { };
+
   etils = callPackage ../development/python-modules/etils { };
 
   etuples = callPackage ../development/python-modules/etuples { };
@@ -12644,8 +12646,6 @@ self: super: with self; {
 
   python-etcd = callPackage ../development/python-modules/python-etcd { };
 
-  python-ethtool = callPackage ../development/python-modules/python-ethtool { };
-
   python-ev3dev2 = callPackage ../development/python-modules/python-ev3dev2 { };
 
   python-fedora = callPackage ../development/python-modules/python-fedora { };
