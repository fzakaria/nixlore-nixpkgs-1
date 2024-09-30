From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/logrotate: test hardened logrotate service
Date: Mon, 30 Sep 2024 09:02:12 +0000
Message-ID: <345466.patch.a656be75d9d1@nixpkgs.nixlore.dev>
In-Reply-To: <345466@nixpkgs.nixlore.dev>
References: <345466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345466/commits/a656be75d9d1df2432512c360bf7cca5b65c3ed0
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/logrotate.nix | 43 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/logrotate.nix b/nixos/tests/logrotate.nix
index 1efbcc4cfed5..ce95c17f151e 100644
--- a/nixos/tests/logrotate.nix
+++ b/nixos/tests/logrotate.nix
@@ -12,7 +12,7 @@ let
 in
 
 import ./make-test-python.nix (
-  { pkgs, ... }:
+  { pkgs, lib, ... }:
   rec {
     name = "logrotate";
     meta = with pkgs.lib.maintainers; {
@@ -86,6 +86,42 @@ import ./make-test-python.nix (
             };
           };
         };
+      keepPerm =
+        { ... }:
+        {
+          systemd.services.foo =
+            let
+              exe = pkgs.writeShellScript "exe" ''
+                while true; do
+                  echo 0123456789abcdef >> /var/log/foo/log
+                  sleep 1s
+                done
+              '';
+            in
+            {
+              wantedBy = [ "multi-user.target" ];
+              serviceConfig = {
+                DynamicUser = true;
+                LogsDirectory = "foo";
+                ExecStart = "${exe}";
+              };
+            };
+
+          systemd.services.logrotate = {
+            serviceConfig = {
+              RestrictAddressFamilies = lib.mkForce "AF_UNIX";
+            };
+          };
+
+          services.logrotate = {
+            enable = true;
+            settings.foo = {
+              files = [ "/var/log/private/foo/log" ];
+              size = "16";
+              postrotate = "systemctl restart foo";
+            };
+          };
+        };
     };
 
     testScript = ''
@@ -138,6 +174,11 @@ import ./make-test-python.nix (
           info = failingMachine.get_unit_info("logrotate-checkconf.service")
           if info["ActiveState"] != "failed":
               raise Exception('logrotate-checkconf.service was not failed')
+      with subtest("Keep permission"):
+          keepPerm.wait_for_unit("foo.service")
+          keepPerm.wait_for_file("/var/log/private/foo/log")
+          keepPerm.succeed("systemctl start logrotate.service")
+          keepPerm.wait_for_file("/var/log/private/foo/log.1")
 
       machine.log(machine.execute("systemd-analyze security logrotate.service | grep -v ✓")[1])
 
