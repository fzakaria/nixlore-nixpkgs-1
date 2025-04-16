From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.mailhog: migrate to runTest
Date: Wed, 16 Apr 2025 08:14:22 +0000
Message-ID: <399113.patch.4aee21a52a9c@nixpkgs.nixlore.dev>
In-Reply-To: <399113@nixpkgs.nixlore.dev>
References: <399113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399113/commits/4aee21a52a9caafc18524bda6da6adb5291d1780
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/mailhog.nix   | 52 +++++++++++++++++++--------------------
 2 files changed, 26 insertions(+), 28 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8e83095a7ded..64c86623fdad 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -766,7 +766,7 @@ in
   magic-wormhole-mailbox-server = runTest ./magic-wormhole-mailbox-server.nix;
   magnetico = handleTest ./magnetico.nix { };
   mailcatcher = runTest ./mailcatcher.nix;
-  mailhog = handleTest ./mailhog.nix { };
+  mailhog = runTest ./mailhog.nix;
   mailpit = runTest ./mailpit.nix;
   mailman = handleTest ./mailman.nix { };
   man = handleTest ./man.nix { };
diff --git a/nixos/tests/mailhog.nix b/nixos/tests/mailhog.nix
index b00d318cb416..ceab93d3b2a8 100644
--- a/nixos/tests/mailhog.nix
+++ b/nixos/tests/mailhog.nix
@@ -1,30 +1,28 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "mailhog";
-    meta.maintainers = with lib.maintainers; [
-      jojosch
-      RTUnreal
-    ];
+{ lib, ... }:
+{
+  name = "mailhog";
+  meta.maintainers = with lib.maintainers; [
+    jojosch
+    RTUnreal
+  ];
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.mailhog.enable = true;
-      };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.mailhog.enable = true;
+    };
 
-    testScript = ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      machine.wait_for_unit("mailhog.service")
-      machine.wait_for_open_port(1025)
-      machine.wait_for_open_port(8025)
-      # Test sendmail wrapper (this uses smtp, which tests the connection)
-      machine.succeed('printf "To: root@example.com\r\n\r\nthis is the body of the email" | sendmail -f sender@example.com')
-      res = machine.succeed(
-          "curl --fail http://localhost:8025/api/v2/messages"
-      )
-      assert all(msg in res for msg in ["this is the body of the email", "sender@example.com", "root@example.com"])
-    '';
-  }
-)
+    machine.wait_for_unit("mailhog.service")
+    machine.wait_for_open_port(1025)
+    machine.wait_for_open_port(8025)
+    # Test sendmail wrapper (this uses smtp, which tests the connection)
+    machine.succeed('printf "To: root@example.com\r\n\r\nthis is the body of the email" | sendmail -f sender@example.com')
+    res = machine.succeed(
+        "curl --fail http://localhost:8025/api/v2/messages"
+    )
+    assert all(msg in res for msg in ["this is the body of the email", "sender@example.com", "root@example.com"])
+  '';
+}
