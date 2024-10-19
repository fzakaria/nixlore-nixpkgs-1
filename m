From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nagstamon: format
Date: Sat, 19 Oct 2024 06:56:49 +0000
Message-ID: <349714.patch.697286bf4dd7@nixpkgs.nixlore.dev>
In-Reply-To: <349714@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714/commits/697286bf4dd701fb2e55ac51251f9561c6b8cbf2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: liberodark <liberodark@gmail.com>
---
 pkgs/by-name/na/nagstamon/package.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
index 9dfe9ac9067e..f09082bdd197 100644
--- a/pkgs/by-name/na/nagstamon/package.nix
+++ b/pkgs/by-name/na/nagstamon/package.nix
@@ -1,4 +1,8 @@
-{ lib, fetchurl, python3Packages }:
+{
+  lib,
+  fetchurl,
+  python3Packages,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "nagstamon";
@@ -13,13 +17,27 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   build-system = with python3Packages; [ setuptools ];
-  dependencies = with python3Packages; [ configparser pyqt6 psutil requests
-     beautifulsoup4 keyring requests-kerberos lxml dbus-python python-dateutil pysocks ];
+  dependencies = with python3Packages; [
+    configparser
+    pyqt6
+    psutil
+    requests
+    beautifulsoup4
+    keyring
+    requests-kerberos
+    lxml
+    dbus-python
+    python-dateutil
+    pysocks
+  ];
 
   meta = with lib; {
     description = "Status monitor for the desktop";
     homepage = "https://nagstamon.de/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ pSub liberodark ];
+    maintainers = with maintainers; [
+      pSub
+      liberodark
+    ];
   };
 }
