From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.python-wifi: drop
Date: Sun, 23 Mar 2025 00:45:18 +0000
Message-ID: <392235.patch.a4df91933365@nixpkgs.nixlore.dev>
In-Reply-To: <392235@nixpkgs.nixlore.dev>
References: <392235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392235/commits/a4df9193336594a898de8385b79184da32868949
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PyPi repository shows only Python2 support, and the package was
disabled for everything that was not Python27.
---
 .../python-modules/python-wifi/default.nix    | 30 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-wifi/default.nix

diff --git a/pkgs/development/python-modules/python-wifi/default.nix b/pkgs/development/python-modules/python-wifi/default.nix
deleted file mode 100644
index 2dfd18079c72..000000000000
--- a/pkgs/development/python-modules/python-wifi/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  isPy27,
-}:
-
-buildPythonPackage rec {
-  pname = "python-wifi";
-  version = "0.6.1";
-  format = "setuptools";
-  disabled = !isPy27;
-
-  src = fetchPypi {
-    inherit pname version;
-    extension = "tar.bz2";
-    sha256 = "149c3dznb63d82143cz5hqdim0mqjysz6p3yk0zv271vq3xnmzvv";
-  };
-
-  meta = with lib; {
-    description = "Read & write wireless card capabilities using the Linux Wireless Extensions";
-    homepage = "http://pythonwifi.tuxfamily.org/";
-    # From the README: "pythonwifi is licensed under LGPLv2+, however, the
-    # examples (e.g. iwconfig.py and iwlist.py) are licensed under GPLv2+."
-    license = with licenses; [
-      lgpl2Plus
-      gpl2Plus
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 643b45e33527..b5c0f3e5fc52 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -595,6 +595,7 @@ mapAliases ({
   python-Levenshtein = levenshtein;
   python-pushover = throw "python-pushover has been removed, since it is unmaintained and is broken"; # added 2023-07-03
   python-subunit = subunit; # added 2021-09-10
+  python-wifi = throw "python-wifi does not support Python3";
   pytest_xdist = pytest-xdist; # added 2021-01-04
   python_simple_hipchat = python-simple-hipchat; # added 2021-07-21
   pytoml = throw "pytoml has been removed because it is unmaintained and is superseded by toml"; # Added 2023-04-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 31f281d266cd..954ba1904f95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13787,8 +13787,6 @@ self: super: with self; {
 
   python-whois = callPackage ../development/python-modules/python-whois { };
 
-  python-wifi = callPackage ../development/python-modules/python-wifi { };
-
   python-wink = callPackage ../development/python-modules/python-wink { };
 
   python-xmp-toolkit = callPackage ../development/python-modules/python-xmp-toolkit { };
