From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] nixosTests.anki-sync-server: migrate to runTest
Date: Thu, 13 Mar 2025 22:59:01 +0000
Message-ID: <389675.patch.8e3f87450292@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/8e3f87450292cad0f5806c9f53f1d758c7f26734
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix        |   2 +-
 nixos/tests/anki-sync-server.nix | 126 +++++++++++++++----------------
 2 files changed, 62 insertions(+), 66 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 088b04d9fc4a..be6357efdc36 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -167,7 +167,7 @@ in {
   amazon-ssm-agent = runTest ./amazon-ssm-agent.nix;
   amd-sev = runTest ./amd-sev.nix;
   angie-api = runTest ./angie-api.nix;
-  anki-sync-server = handleTest ./anki-sync-server.nix {};
+  anki-sync-server = runTest ./anki-sync-server.nix;
   anuko-time-tracker = handleTest ./anuko-time-tracker.nix {};
   apcupsd = handleTest ./apcupsd.nix {};
   apfs = runTest ./apfs.nix;
diff --git a/nixos/tests/anki-sync-server.nix b/nixos/tests/anki-sync-server.nix
index 49075e1d7705..07794db35b09 100644
--- a/nixos/tests/anki-sync-server.nix
+++ b/nixos/tests/anki-sync-server.nix
@@ -1,75 +1,71 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  let
-    ankiSyncTest = pkgs.writeScript "anki-sync-test.py" ''
-      #!${pkgs.python3}/bin/python
+{ pkgs, ... }:
+let
+  ankiSyncTest = pkgs.writeScript "anki-sync-test.py" ''
+    #!${pkgs.python3}/bin/python
 
-      import sys
+    import sys
 
-      # get site paths from anki itself
-      from runpy import run_path
-      run_path("${pkgs.anki}/bin/.anki-wrapped")
-      import anki
+    # get site paths from anki itself
+    from runpy import run_path
+    run_path("${pkgs.anki}/bin/.anki-wrapped")
+    import anki
 
-      col = anki.collection.Collection('test_collection')
-      endpoint = 'http://localhost:27701'
+    col = anki.collection.Collection('test_collection')
+    endpoint = 'http://localhost:27701'
 
-      # Sanity check: verify bad login fails
-      try:
-         col.sync_login('baduser', 'badpass', endpoint)
-         print("bad user login worked?!")
-         sys.exit(1)
-      except anki.errors.SyncError:
-          pass
+    # Sanity check: verify bad login fails
+    try:
+       col.sync_login('baduser', 'badpass', endpoint)
+       print("bad user login worked?!")
+       sys.exit(1)
+    except anki.errors.SyncError:
+        pass
 
-      # test logging in to users
-      col.sync_login('user', 'password', endpoint)
-      col.sync_login('passfileuser', 'passfilepassword', endpoint)
+    # test logging in to users
+    col.sync_login('user', 'password', endpoint)
+    col.sync_login('passfileuser', 'passfilepassword', endpoint)
 
-      # Test actual sync. login apparently doesn't remember the endpoint...
-      login = col.sync_login('user', 'password', endpoint)
-      login.endpoint = endpoint
-      sync = col.sync_collection(login, False)
-      assert sync.required == sync.NO_CHANGES
-      # TODO: create an archive with server content including a test card
-      # and check we got it?
-    '';
-    testPasswordFile = pkgs.writeText "anki-password" "passfilepassword";
-  in
-  {
-    name = "anki-sync-server";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ martinetd ];
-    };
+    # Test actual sync. login apparently doesn't remember the endpoint...
+    login = col.sync_login('user', 'password', endpoint)
+    login.endpoint = endpoint
+    sync = col.sync_collection(login, False)
+    assert sync.required == sync.NO_CHANGES
+    # TODO: create an archive with server content including a test card
+    # and check we got it?
+  '';
+  testPasswordFile = pkgs.writeText "anki-password" "passfilepassword";
+in
+{
+  name = "anki-sync-server";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ martinetd ];
+  };
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.anki-sync-server = {
-          enable = true;
-          users = [
-            {
-              username = "user";
-              password = "password";
-            }
-            {
-              username = "passfileuser";
-              passwordFile = testPasswordFile;
-            }
-          ];
-        };
-      };
+  nodes.machine = {
+    services.anki-sync-server = {
+      enable = true;
+      users = [
+        {
+          username = "user";
+          password = "password";
+        }
+        {
+          username = "passfileuser";
+          passwordFile = testPasswordFile;
+        }
+      ];
+    };
+  };
 
-    testScript = ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      with subtest("Server starts successfully"):
-          # service won't start without users
-          machine.wait_for_unit("anki-sync-server.service")
-          machine.wait_for_open_port(27701)
+    with subtest("Server starts successfully"):
+        # service won't start without users
+        machine.wait_for_unit("anki-sync-server.service")
+        machine.wait_for_open_port(27701)
 
-      with subtest("Can sync"):
-          machine.succeed("${ankiSyncTest}")
-    '';
-  }
-)
+    with subtest("Can sync"):
+        machine.succeed("${ankiSyncTest}")
+  '';
+}
