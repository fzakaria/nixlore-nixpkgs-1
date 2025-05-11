From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/dotool: ensure dotool can only be used by root by default
Date: Sun, 11 May 2025 20:29:12 +0000
Message-ID: <406262.patch.ff2b4e5824bf@nixpkgs.nixlore.dev>
In-Reply-To: <406262@nixpkgs.nixlore.dev>
References: <406262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406262/commits/ff2b4e5824bf5752e38e4741f6de1420bebd374c
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dotool.nix | 63 ++++++++++++++++++++++++++++++++----------
 1 file changed, 49 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/dotool.nix b/nixos/tests/dotool.nix
index 982f8d2b9b3a..92855f73211f 100644
--- a/nixos/tests/dotool.nix
+++ b/nixos/tests/dotool.nix
@@ -1,28 +1,63 @@
-{ lib, ... }:
-{
-  name = "dotool";
-  meta.maintainers = with lib.maintainers; [ dtomvan ];
-
-  enableOCR = true;
-
-  nodes.machine = {
+{ lib, pkgs, ... }:
+let
+  mkMachine = enable: {
     imports = [ ./common/user-account.nix ];
 
     programs.dotool = {
-      enable = true;
+      # On the red machine, make sure that the default is false
+      enable = lib.mkIf enable true;
       allowedUsers = [ "alice" ];
     };
 
     services.getty.autologinUser = "alice";
   };
+in
+{
+  name = "dotool";
+  meta.maintainers = with lib.maintainers; [ dtomvan ];
+
+  # The idea is to test wether or not the dotool module actually grants extra
+  # permissions or not. Just `nix-shell -p dotool` should not work without
+  # root because of security concerns.
+  nodes = {
+    red = mkMachine false // {
+      # install dotool without module
+      environment.systemPackages = with pkgs; [ dotool ];
+    };
+    green = mkMachine true;
+  };
+
+  enableOCR = true;
 
   testScript = ''
     start_all()
 
-    machine.wait_for_unit("multi-user.target")
-    machine.wait_for_text("alice")
-    machine.succeed("echo 'type echo \"Hello world\" > /tmp/output' | sudo -u alice -i dotool")
-    machine.succeed("echo 'key enter' | sudo -u alice -i dotool")
-    machine.wait_until_succeeds("grep -F 'Hello world' /tmp/output")
+    output = "/tmp/output"
+    message = "Hello world"
+
+    def begin(machine):
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_text("alice")
+      machine.fail(f"stat {output}")
+
+    def find_message(machine):
+      machine.wait_until_succeeds(f"grep -F '{message}' {output}")
+
+    def run_dotool(account):
+      return f"echo $'type echo \"{message}\" > {output}\nkey enter' | sudo -u {account} -i dotool"
+
+    begin(green)
+    with subtest("dotool works with the module enabled"):
+      green.succeed(run_dotool("alice"))
+      find_message(green)
+
+    begin(red)
+    with subtest("dotool fails with the module disabled"):
+      red.fail(run_dotool("alice"))
+      red.fail(f"stat {output}")
+
+    with subtest("root can always use dotool"):
+      red.succeed(run_dotool("root"))
+      find_message(red)
   '';
 }
