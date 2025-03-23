From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.geeknote: drop
Date: Sun, 23 Mar 2025 00:45:14 +0000
Message-ID: <392235.patch.6169a5e158d0@nixpkgs.nixlore.dev>
In-Reply-To: <392235@nixpkgs.nixlore.dev>
References: <392235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392235/commits/6169a5e158d0a919ec26a8a67ad5c10b3ec5903d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the Python2 library evernote, and is disabled for any Python
version that is not Python27.
---
 .../python-modules/geeknote/default.nix       | 48 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/geeknote/default.nix

diff --git a/pkgs/development/python-modules/geeknote/default.nix b/pkgs/development/python-modules/geeknote/default.nix
deleted file mode 100644
index 1aeeabd92f29..000000000000
--- a/pkgs/development/python-modules/geeknote/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  isPy27,
-  thrift,
-  beautifulsoup4,
-  markdown2,
-  sqlalchemy,
-  html2text,
-  evernote,
-}:
-
-buildPythonPackage {
-  version = "2015-05-11";
-  format = "setuptools";
-  pname = "geeknote";
-  disabled = !isPy27;
-
-  src = fetchFromGitHub {
-    owner = "VitaliyRodnenko";
-    repo = "geeknote";
-    rev = "8489a87d044e164edb321ba9acca8d4631de3dca";
-    sha256 = "0l16v4xnyqnsf84b1pma0jmdyxvmfwcv3sm8slrv3zv7zpmcm3lf";
-  };
-
-  /*
-    build with tests fails with "Can not create application dirictory :
-    /homeless-shelter/.geeknotebuilder".
-  */
-  doCheck = false;
-
-  propagatedBuildInputs = [
-    thrift
-    beautifulsoup4
-    markdown2
-    sqlalchemy
-    html2text
-    evernote
-  ];
-
-  meta = with lib; {
-    description = "Work with Evernote from command line";
-    homepage = "http://www.geeknote.me";
-    license = licenses.gpl1Only;
-    maintainers = with maintainers; [ hbunke ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9b3bfa0d88b8..3a7c989cd7ae 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -262,6 +262,7 @@ mapAliases ({
   gbulb = throw "gbulb has been removed as it is unmaintained and no longer compatible with PyGObject 3.50."; # added 2024-10-14
   gcs-oauth2-boto-plugin = throw "gcs-oauth2-boto-plugin was removed as it depends on the removed boto package"; # Added 2024-09-22
   gdtoolkit = throw "gdtoolkit has been promoted to a top-level attribute name: `pkgs.gdtoolkit`"; # added 2023-02-15
+  geeknote = throw "geeknote depends on the Python2-only library evernote"; # Added 2025-03-22
   GeoIP = geoip; # added 2023-02-19
   gigalixir = throw "gigalixir has been promoted to a top-level attribute name: `pkgs.gigalixir`"; # Added 2022-10-02
   gitdb2 = throw "gitdb2 has been deprecated, use gitdb instead."; # added 2020-03-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f49f6b5d1ca9..9a0d830ac66b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5236,8 +5236,6 @@ self: super: with self; {
     python3 = python;
   });
 
-  geeknote = callPackage ../development/python-modules/geeknote { };
-
   gehomesdk = callPackage ../development/python-modules/gehomesdk { };
 
   gekitchen = callPackage ../development/python-modules/gekitchen { };
