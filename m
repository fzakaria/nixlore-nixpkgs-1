From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.fail2ban: migrate to runTest
Date: Sun, 30 Mar 2025 18:50:00 +0000
Message-ID: <394697.patch.db295adea6af@nixpkgs.nixlore.dev>
In-Reply-To: <394697@nixpkgs.nixlore.dev>
References: <394697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394697/commits/db295adea6af1be3b351ceea7324cad07ec0edd8
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/fail2ban.nix  | 32 +++++++++++++++-----------------
 2 files changed, 16 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a29269a668bc..5ed219ab1823 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -386,7 +386,7 @@ in {
   etebase-server = handleTest ./etebase-server.nix {};
   etesync-dav = handleTest ./etesync-dav.nix {};
   evcc = runTest ./evcc.nix;
-  fail2ban = handleTest ./fail2ban.nix { };
+  fail2ban = runTest ./fail2ban.nix;
   fakeroute = handleTest ./fakeroute.nix {};
   fancontrol = handleTest ./fancontrol.nix {};
   fanout = handleTest ./fanout.nix {};
diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index fc12b7aede56..93cea3f37c90 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -1,21 +1,19 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "fail2ban";
+{ pkgs, ... }:
+{
+  name = "fail2ban";
 
-    nodes.machine = _: {
-      services.fail2ban = {
-        enable = true;
-        bantime-increment.enable = true;
-      };
-
-      services.openssh.enable = true;
+  nodes.machine = _: {
+    services.fail2ban = {
+      enable = true;
+      bantime-increment.enable = true;
     };
 
-    testScript = ''
-      machine.wait_for_unit("multi-user.target")
+    services.openssh.enable = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
 
-      machine.wait_for_unit("fail2ban")
-    '';
-  }
-)
+    machine.wait_for_unit("fail2ban")
+  '';
+}
