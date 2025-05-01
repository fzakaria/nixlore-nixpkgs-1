From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/eintopf: switch to runTest
Date: Thu, 01 May 2025 09:49:45 +0000
Message-ID: <403263.patch.b62f2530fcc3@nixpkgs.nixlore.dev>
In-Reply-To: <403263@nixpkgs.nixlore.dev>
References: <403263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403263/commits/b62f2530fcc399ea8ef9f44dcfa3ba1c95cc6439
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/eintopf.nix   | 44 +++++++++++++++++++--------------------
 2 files changed, 22 insertions(+), 24 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2cada8eaaa0f..c0902c5b4526 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -421,7 +421,7 @@ in
   ecryptfs = handleTest ./ecryptfs.nix { };
   fscrypt = handleTest ./fscrypt.nix { };
   fastnetmon-advanced = runTest ./fastnetmon-advanced.nix;
-  eintopf = handleTest ./eintopf.nix { };
+  eintopf = runTest ./eintopf.nix;
   ejabberd = handleTest ./xmpp/ejabberd.nix { };
   elk = handleTestOn [ "x86_64-linux" ] ./elk.nix { };
   emacs-daemon = runTest ./emacs-daemon.nix;
diff --git a/nixos/tests/eintopf.nix b/nixos/tests/eintopf.nix
index 6e3992677da2..11e1158456f1 100644
--- a/nixos/tests/eintopf.nix
+++ b/nixos/tests/eintopf.nix
@@ -1,26 +1,24 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "eintopf";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ onny ];
-    };
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "eintopf";
+  meta.maintainers = with lib.maintainers; [ onny ];
 
-    nodes = {
-      eintopf =
-        { config, pkgs, ... }:
-        {
-          services.eintopf = {
-            enable = true;
-          };
-        };
+  nodes = {
+    eintopf = {
+      services.eintopf.enable = true;
     };
+  };
+
+  testScript = ''
+    eintopf.start
+    eintopf.wait_for_unit("eintopf.service")
+    eintopf.wait_for_open_port(3333)
+    eintopf.succeed("curl -sSfL http://eintopf:3333 | grep 'No events available'")
+  '';
 
-    testScript = ''
-      eintopf.start
-      eintopf.wait_for_unit("eintopf.service")
-      eintopf.wait_for_open_port(3333)
-      eintopf.succeed("curl -sSfL http://eintopf:3333 | grep 'Es sind keine Veranstaltungen eingetragen'")
-    '';
-  }
-)
+}
