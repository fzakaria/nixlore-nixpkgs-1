From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etesync-dav: format
Date: Tue, 03 Dec 2024 00:18:32 +0000
Message-ID: <361272.patch.7bd33c314fe8@nixpkgs.nixlore.dev>
In-Reply-To: <361272@nixpkgs.nixlore.dev>
References: <361272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361272/commits/7bd33c314fe8610db5f3645f552b76c70694d163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etesync-dav/package.nix | 52 ++++++++++++++-----------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/et/etesync-dav/package.nix b/pkgs/by-name/et/etesync-dav/package.nix
index 00b9c2227b90..56496205babc 100644
--- a/pkgs/by-name/et/etesync-dav/package.nix
+++ b/pkgs/by-name/et/etesync-dav/package.nix
@@ -1,11 +1,11 @@
-{ lib
-, stdenv
-, nixosTests
-, python3
-, fetchFromGitHub
-, radicale
+{
+  lib,
+  stdenv,
+  nixosTests,
+  python3,
+  fetchFromGitHub,
+  radicale,
 }:
-
 python3.pkgs.buildPythonApplication {
   pname = "etesync-dav";
   version = "0.32.1-unstable-2024-09-02";
@@ -17,18 +17,21 @@ python3.pkgs.buildPythonApplication {
     hash = "sha256-wWhwnOlwE1rFgROTSj90hlSw4k48fIEdk5CJOXoecuQ=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
-    appdirs
-    etebase
-    etesync
-    flask
-    flask-wtf
-    msgpack
-    setuptools
-    (python.pkgs.toPythonModule (radicale.override { python3 = python; }))
-    requests
-    types-setuptools
-  ] ++ requests.optional-dependencies.socks;
+  propagatedBuildInputs =
+    with python3.pkgs;
+    [
+      appdirs
+      etebase
+      etesync
+      flask
+      flask-wtf
+      msgpack
+      setuptools
+      (python.pkgs.toPythonModule (radicale.override { python3 = python; }))
+      requests
+      types-setuptools
+    ]
+    ++ requests.optional-dependencies.socks;
 
   doCheck = false;
 
@@ -36,12 +39,15 @@ python3.pkgs.buildPythonApplication {
     inherit (nixosTests) etesync-dav;
   };
 
-  meta = with lib; {
-    homepage = "https://www.etesync.com/";
+  meta = {
+    homepage = "https://www.etesync.com";
     description = "Secure, end-to-end encrypted, and privacy respecting sync for contacts, calendars and tasks";
     mainProgram = "etesync-dav";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ thyol valodim ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      thyol
+      valodim
+    ];
     broken = stdenv.hostPlatform.isDarwin; # pyobjc-framework-Cocoa is missing
   };
 }
