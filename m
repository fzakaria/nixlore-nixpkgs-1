From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] onionshare: format
Date: Thu, 28 Nov 2024 16:19:49 +0000
Message-ID: <359885.patch.c2c53cb7b1c2@nixpkgs.nixlore.dev>
In-Reply-To: <359885@nixpkgs.nixlore.dev>
References: <359885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359885/commits/c2c53cb7b1c2f3da4fd724753c441f9c4fc3c31a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/onionshare/default.nix         | 102 ++++++++++--------
 1 file changed, 59 insertions(+), 43 deletions(-)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index e0b6a80c1749..993fbdcbf9ae 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, meek
-, obfs4
-, python3
-, qt5
-, snowflake
-, substituteAll
-, tor
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  meek,
+  obfs4,
+  python3,
+  qt5,
+  snowflake,
+  substituteAll,
+  tor,
 }:
 
 let
@@ -55,7 +56,12 @@ rec {
       # hardcode store paths of dependencies
       (substituteAll {
         src = ./fix-paths.patch;
-        inherit tor meek obfs4 snowflake;
+        inherit
+          tor
+          meek
+          obfs4
+          snowflake
+          ;
         inherit (tor) geoip;
       })
 
@@ -68,26 +74,29 @@ rec {
         hash = "sha256-4XkqaEhMhvj6PyMssnLfXRazdP4k+c9mMDveho7pWg8=";
       })
     ];
-    dependencies = with python3.pkgs; [
-      colorama
-      flask
-      flask-compress
-      flask-socketio
-      gevent-websocket
-      packaging
-      psutil
-      pycrypto
-      pynacl
-      pyside6
-      pysocks
-      qrcode
-      requests
-      setuptools
-      stem
-      unidecode
-      waitress
-      werkzeug
-    ] ++ requests.optional-dependencies.socks;
+    dependencies =
+      with python3.pkgs;
+      [
+        colorama
+        flask
+        flask-compress
+        flask-socketio
+        gevent-websocket
+        packaging
+        psutil
+        pycrypto
+        pynacl
+        pyside6
+        pysocks
+        qrcode
+        requests
+        setuptools
+        stem
+        unidecode
+        waitress
+        werkzeug
+      ]
+      ++ requests.optional-dependencies.socks;
 
     buildInputs = [
       obfs4
@@ -103,16 +112,18 @@ rec {
       export HOME="$(mktemp -d)"
     '';
 
-    disabledTests = lib.optionals stdenv.hostPlatform.isLinux [
-      "test_get_tor_paths_linux"  # expects /usr instead of /nix/store
-    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # requires meek-client which is not packaged
-      "test_get_tor_paths_darwin"
-      # on darwin (and only on darwin) onionshare attempts to discover
-      # user's *real* homedir via /etc/passwd, making it more painful
-      # to fake
-      "test_receive_mode_webhook"
-    ];
+    disabledTests =
+      lib.optionals stdenv.hostPlatform.isLinux [
+        "test_get_tor_paths_linux" # expects /usr instead of /nix/store
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # requires meek-client which is not packaged
+        "test_get_tor_paths_darwin"
+        # on darwin (and only on darwin) onionshare attempts to discover
+        # user's *real* homedir via /etc/passwd, making it more painful
+        # to fake
+        "test_receive_mode_webhook"
+      ];
 
     meta = meta // {
       mainProgram = "onionshare-cli";
@@ -127,7 +138,12 @@ rec {
       # hardcode store paths of dependencies
       (substituteAll {
         src = ./fix-paths-gui.patch;
-        inherit tor meek obfs4 snowflake;
+        inherit
+          tor
+          meek
+          obfs4
+          snowflake
+          ;
         inherit (tor) geoip;
       })
 
