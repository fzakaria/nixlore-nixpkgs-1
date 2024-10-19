From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nagstamon: move to by-name
Date: Sat, 19 Oct 2024 06:56:48 +0000
Message-ID: <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
In-Reply-To: <349714@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714/commits/250ac961c138aa67757a20d517f8d0c9a99b49d1
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: liberodark <liberodark@gmail.com>
---
 pkgs/by-name/na/nagstamon/package.nix | 25 +++++++++++++++++++++++++
 pkgs/tools/misc/nagstamon/default.nix | 25 -------------------------
 pkgs/top-level/all-packages.nix       |  4 ----
 3 files changed, 25 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/na/nagstamon/package.nix
 delete mode 100644 pkgs/tools/misc/nagstamon/default.nix

diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
new file mode 100644
index 000000000000..9dfe9ac9067e
--- /dev/null
+++ b/pkgs/by-name/na/nagstamon/package.nix
@@ -0,0 +1,25 @@
+{ lib, fetchurl, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nagstamon";
+  version = "3.14.0";
+
+  src = fetchurl {
+    url = "https://github.com/HenriWahl/Nagstamon/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "sha256-9RxQ/rfvoyjSUsY4tmAkBdVQqZYi3X6PBzQYFIeenzA=";
+  };
+
+  # Test assumes darwin
+  doCheck = false;
+
+  build-system = with python3Packages; [ setuptools ];
+  dependencies = with python3Packages; [ configparser pyqt6 psutil requests
+     beautifulsoup4 keyring requests-kerberos lxml dbus-python python-dateutil pysocks ];
+
+  meta = with lib; {
+    description = "Status monitor for the desktop";
+    homepage = "https://nagstamon.de/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ pSub liberodark ];
+  };
+}
diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
deleted file mode 100644
index f004ad9b42fd..000000000000
--- a/pkgs/tools/misc/nagstamon/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, fetchurl, pythonPackages }:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "nagstamon";
-  version = "3.14.0";
-
-  src = fetchurl {
-    url = "https://github.com/HenriWahl/Nagstamon/archive/refs/tags/v${version}.tar.gz";
-    sha256 = "sha256-9RxQ/rfvoyjSUsY4tmAkBdVQqZYi3X6PBzQYFIeenzA=";
-  };
-
-  # Test assumes darwin
-  doCheck = false;
-
-  build-system = with pythonPackages; [ setuptools ];
-  dependencies = with pythonPackages; [ configparser pyqt6 psutil requests
-     beautifulsoup4 keyring requests-kerberos lxml dbus-python python-dateutil pysocks ];
-
-  meta = with lib; {
-    description = "Status monitor for the desktop";
-    homepage = "https://nagstamon.de/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ pSub liberodark ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bd94a560651..e8bb70705d8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4258,10 +4258,6 @@ with pkgs;
 
   mx-puppet-discord = callPackage ../servers/mx-puppet-discord { };
 
-  nagstamon = callPackage ../tools/misc/nagstamon {
-    pythonPackages = python3Packages;
-  };
-
   nanoemoji = with python3Packages; toPythonApplication nanoemoji;
 
   nbtscanner = callPackage ../tools/security/nbtscanner {
