From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-unshare: remove
Date: Sun, 25 May 2025 21:19:36 +0000
Message-ID: <410926.patch.225c8d242342@nixpkgs.nixlore.dev>
In-Reply-To: <410926@nixpkgs.nixlore.dev>
References: <410926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410926/commits/225c8d24234234190c9b3f8edd11f3c6a0df83bc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained since 2016
---
 .../python-modules/python-unshare/default.nix | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-unshare/default.nix

diff --git a/pkgs/development/python-modules/python-unshare/default.nix b/pkgs/development/python-modules/python-unshare/default.nix
deleted file mode 100644
index 1cfe02a07e2e..000000000000
--- a/pkgs/development/python-modules/python-unshare/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage {
-  pname = "python-unshare";
-  # pypi version doesn't support Python 3 and the package didn't update for a long time:
-  # https://github.com/TheTincho/python-unshare/pull/8
-  version = "unstable-2018-05-20";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "TheTincho";
-    repo = "python-unshare";
-    rev = "4e98c177bdeb24c5dcfcd66c457845a776bbb75c";
-    sha256 = "1h9biinhy5m7r2cj4abhvsg2hb6xjny3n2dxnj1336zpa082ys3h";
-  };
-
-  meta = with lib; {
-    description = "Python bindings for the Linux unshare() syscall";
-    homepage = "https://github.com/thetincho/python-unshare";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b94e26f4121e..ad4010681d37 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -562,6 +562,7 @@ mapAliases ({
   python-ethtool = ethtool; # added 2024-07-23
   python-myq = throw "python-myq has been removed, as the service provider has decided to block its API requests"; # added 2023-12-07
   python-picnic-api = throw "python-picnic-api was removed because Home Assistant switched to python-picnic-api2"; # added 2025-03-05
+  python-unshare = throw "python-unshare was removed as unmaintained since 2016"; # added 2025-05-25
   pytrends = throw "pytrends has been removed, as it no longer works and is abandoned upstream"; # added 2025-02-02
   pyqt4 = throw "pyqt4 has been removed, because it depended on the long EOL qt4"; # added 2022-06-09
   pyqt5_sip = pyqt5-sip; # added 2024-01-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7517bfd26122..8105151b0e60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14377,8 +14377,6 @@ self: super: with self; {
 
   python-ulid = callPackage ../development/python-modules/python-ulid { };
 
-  python-unshare = callPackage ../development/python-modules/python-unshare { };
-
   python-utils = callPackage ../development/python-modules/python-utils { };
 
   python-vagrant = callPackage ../development/python-modules/python-vagrant { };
