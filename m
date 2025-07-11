From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Update nixos/tests/rustical.nix
Date: Fri, 11 Jul 2025 00:00:45 +0000
Message-ID: <424188.patch.4dfe211a7de9@nixpkgs.nixlore.dev>
In-Reply-To: <424188@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188/commits/4dfe211a7de946659874cff63d373557ea98da18
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/tests/rustical.nix | 48 +++++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/rustical.nix b/nixos/tests/rustical.nix
index 00cd481bbb2e..76c659234693 100644
--- a/nixos/tests/rustical.nix
+++ b/nixos/tests/rustical.nix
@@ -1,20 +1,52 @@
-{ ... }:
+{ pkgs, lib, ... }:
 {
   name = "rustical";
+  meta.maintainers = pkgs.rustical.meta.maintainers;
 
   nodes.machine =
-    { ... }:
+    { pkgs, ... }:
     {
-      services.rustical = {
-        enable = true;
-      };
+      services.rustical.enable = true;
+      environment.systemPackages = with pkgs; [ calendar-cli ];
     };
 
-  testScript = ''
-    start_all()
+  testScript = let
+    createPrincipalScript = pkgs.writeScript "rustical-create-principal" ''
+      #!${lib.getExe pkgs.expect}
+      spawn rustical principals create alice --password
+      expect "Enter your password:\r"
+      send "foobar\r"
+      expect eof
+    '';
 
+    calendarCliConfig = (pkgs.formats.json { }).generate "rustical-test-calendar-cli.json" {
+      default = {
+        caldav_user = "alice";
+        caldav_url = "http://localhost:4000/caldav/";
+        calendar_url = "http://localhost:4000/caldav/principal/alice";
+      };
+      testcal = {
+        inherits = "default";
+        calendar_url = "http://localhost:4000/caldav/principal/alice/testcal";
+      };
+    };
+  in ''
     machine.wait_for_unit("rustical.service")
     machine.wait_for_open_port(4000)
-    machine.succeed("curl --fail http://localhost:4000")
+
+    with subtest("Smoketest"):
+      machine.succeed("curl --fail http://localhost:4000")
+
+    with subtest("Create principal"):
+      machine.succeed("sudo -- ${createPrincipalScript}")
+      machine.succeed("sudo -- rustical principals list | grep alice")
+
+    with subtest("Generate token for principal"):
+      machine.succeed("curl -f -c cookies.txt -d 'username=alice&password=foobar' http://localhost:4000/frontend/login")
+      machine.succeed("curl -f -b cookies.txt -d 'name=mytoken' http://localhost:4000/frontend/user/alice/app_token > token.txt")
+
+    with subtest("Interact with caldav"):
+      machine.succeed('calendar-cli --config-file ${calendarCliConfig} --caldav-pass "$(cat token.txt)" calendar create testcal')
+      machine.succeed('calendar-cli --config-file ${calendarCliConfig} --config-section testcal --caldav-pass "$(cat token.txt)" calendar add 2013-10-01 testevent')
   '';
 }
