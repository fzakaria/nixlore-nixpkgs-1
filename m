From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.cyrus-imap: enhance mail test
Date: Tue, 13 May 2025 10:31:22 +0000
Message-ID: <406730.patch.edcd3a8f8117@nixpkgs.nixlore.dev>
In-Reply-To: <406730@nixpkgs.nixlore.dev>
References: <406730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406730/commits/edcd3a8f81172cce69e441593bf128d5807ef9bc
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cyrus-imap.nix | 281 ++++++++++++++++++++++++-------------
 1 file changed, 183 insertions(+), 98 deletions(-)

diff --git a/nixos/tests/cyrus-imap.nix b/nixos/tests/cyrus-imap.nix
index 36145ed4748e..ec7436a8cdbc 100644
--- a/nixos/tests/cyrus-imap.nix
+++ b/nixos/tests/cyrus-imap.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "cyrus-imap";
 
@@ -6,115 +6,200 @@
     maintainers = with lib.maintainers; [ moraxyc ];
   };
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      environment.systemPackages = with pkgs; [
-        curl
-        sudo
-      ];
-      services.saslauthd = {
-        enable = true;
-        config = ''
-          DESC="SASL Authentication Daemon"
-          NAME="saslauthd"
-          MECH_OPTIONS=""
-          THREADS=5
-          START=yes
-          OPTIONS="-c -m /run/saslauthd"
-        '';
-      };
-      services.cyrus-imap = {
-        enable = true;
-        cyrusSettings = {
-          START = {
-            recover = {
-              cmd = [
-                "ctl_cyrusdb"
-                "-r"
-              ];
-            };
+  nodes = {
+    server =
+      { pkgs, ... }:
+      {
+        imports = [ ./common/user-account.nix ];
+        environment.systemPackages =
+          let
+            sendTestMail = pkgs.writeScriptBin "send-testmail" ''
+              #!${pkgs.runtimeShell}
+              exec sendmail -vt <<MAIL
+              From: alice@localhost
+              To: bob@localhost
+              Subject: Very important!
+
+              Hello world!
+              MAIL
+            '';
+
+            prepareMailBoxes =
+              pkgs.writers.writePython3Bin "prepare-mailbox"
+                {
+                  libraries = [ pkgs.python3Packages.pexpect ];
+                }
+                ''
+                  import pexpect
+
+                  child = pexpect.spawn('cyradm --user cyrus 127.0.0.1')
+
+                  child.expect('Password:')
+                  child.sendline('secret')
+
+                  child.expect('127.0.0.1>')
+                  child.sendline('cm user/alice')
+
+                  child.expect('127.0.0.1>')
+                  child.sendline('cm user/bob')
+
+                  child.expect('127.0.0.1>')
+                  child.sendline('quit')
+
+                  child.expect(pexpect.EOF)
+                '';
+          in
+          with pkgs;
+          [
+            curl
+            sudo
+            cyrus_sasl.bin
+            sendTestMail
+            prepareMailBoxes
+          ];
+        services.postfix = {
+          enable = true;
+          config = {
+            mailbox_transport = "lmtp:unix:/run/cyrus/lmtp";
           };
-          EVENTS = {
-            tlsprune = {
-              cmd = [ "tls_prune" ];
-              at = 400;
-            };
-            delprune = {
-              cmd = [
-                "cyr_expire"
-                "-E"
-                "3"
-              ];
-              at = 400;
-            };
-            deleteprune = {
-              cmd = [
-                "cyr_expire"
-                "-E"
-                "4"
-                "-D"
-                "28"
-              ];
-              at = 430;
-            };
-            expungeprune = {
-              cmd = [
-                "cyr_expire"
-                "-E"
-                "4"
-                "-X"
-                "28"
-              ];
-              at = 445;
-            };
-            checkpoint = {
-              cmd = [
-                "ctl_cyrusdb"
-                "-c"
-              ];
-              period = 30;
-            };
+        };
+        services.saslauthd = {
+          enable = true;
+          config = ''
+            DESC="SASL Authentication Daemon"
+            NAME="saslauthd"
+            MECH_OPTIONS=""
+            THREADS=5
+            START=yes
+            OPTIONS="-c -m /run/saslauthd"
+          '';
+        };
+        services.cyrus-imap = {
+          enable = true;
+          imapdSettings = {
+            admins = [ "cyrus" ];
+            allowplaintext = true;
+            defaultdomain = "localhost";
+            defaultpartition = "default";
+            partition-default = "/var/lib/cyrus/storage";
+            duplicate_db_path = "/run/cyrus/db/deliver.db";
+            hashimapspool = true;
+            httpmodules = [
+              "carddav"
+              "caldav"
+            ];
+            mboxname_lockpath = "/run/cyrus/lock";
+            popminpoll = 1;
+            proc_path = "/run/cyrus/proc";
+            ptscache_db_path = "/run/cyrus/db/ptscache.db";
+            sasl_auto_transition = true;
+            sasl_pwcheck_method = [ "saslauthd" ];
+            sievedir = "/var/lib/cyrus/sieve";
+            statuscache_db_path = "/run/cyrus/db/statuscache.db";
+            syslog_prefix = "cyrus";
+            tls_client_ca_dir = "/etc/ssl/certs";
+            tls_session_timeout = 1440;
+            tls_sessions_db_path = "/run/cyrus/db/tls_sessions.db";
+            virtdomains = "off";
           };
-          SERVICES = {
-            http = {
-              cmd = [ "httpd" ];
-              listen = "80";
-              prefork = 0;
+          cyrusSettings = {
+            START = {
+              recover = {
+                cmd = [
+                  "ctl_cyrusdb"
+                  "-r"
+                ];
+              };
             };
-            imap = {
-              cmd = [ "imapd" ];
-              listen = "143";
-              prefork = 0;
+            EVENTS = {
+              tlsprune = {
+                cmd = [ "tls_prune" ];
+                at = 400;
+              };
+              delprune = {
+                cmd = [
+                  "cyr_expire"
+                  "-E"
+                  "3"
+                ];
+                at = 400;
+              };
+              deleteprune = {
+                cmd = [
+                  "cyr_expire"
+                  "-E"
+                  "4"
+                  "-D"
+                  "28"
+                ];
+                at = 430;
+              };
+              expungeprune = {
+                cmd = [
+                  "cyr_expire"
+                  "-E"
+                  "4"
+                  "-X"
+                  "28"
+                ];
+                at = 445;
+              };
+              checkpoint = {
+                cmd = [
+                  "ctl_cyrusdb"
+                  "-c"
+                ];
+                period = 30;
+              };
             };
-            lmtpunix = {
-              cmd = [ "lmtpd" ];
-              listen = "/run/cyrus/lmtp";
-              prefork = 0;
-            };
-            notify = {
-              cmd = [ "notifyd" ];
-              listen = "/run/cyrus/notify";
-              proto = "udp";
-              prefork = 0;
+            SERVICES = {
+              http = {
+                cmd = [ "httpd" ];
+                listen = "80";
+                prefork = 0;
+              };
+              imap = {
+                cmd = [ "imapd" ];
+                listen = "143";
+                prefork = 0;
+              };
+              lmtpunix = {
+                cmd = [ "lmtpd" ];
+                listen = "/run/cyrus/lmtp";
+                prefork = 0;
+              };
+              notify = {
+                cmd = [ "notifyd" ];
+                listen = "/run/cyrus/notify";
+                proto = "udp";
+                prefork = 0;
+              };
             };
           };
         };
       };
-    };
+  };
 
   testScript = ''
-    machine.wait_for_unit("saslauthd.service")
-    machine.wait_for_unit("cyrus-imap.service")
+    with subtest("Check basic services and open ports"):
+        server.wait_for_unit("saslauthd.service")
+        server.wait_for_unit("cyrus-imap.service")
+        server.wait_for_open_port(80)
+        server.wait_for_open_port(143)
 
-    machine.wait_for_open_port(80)
-    machine.wait_for_open_port(143)
+    with subtest("Set SASL passwords"):
+        server.succeed("echo 'secret' | saslpasswd2 -p -c cyrus")
+        server.succeed("echo 'secret' | saslpasswd2 -p -c alice")
+        server.succeed("echo 'secret' | saslpasswd2 -p -c bob")
+        server.succeed("chown cyrus /etc/sasldb2")
 
-    machine.succeed("echo 'secret' | ${lib.getExe' pkgs.cyrus_sasl.bin "saslpasswd2"} -p -c cyrus")
-    machine.succeed("chown cyrus /etc/sasldb2")
+    with subtest("Test login"):
+        server.succeed("curl --verbose --fail --max-time 10 imap://cyrus:secret@localhost:143")
+        server.fail("curl --verbose --fail --max-time 10 imap://cyrus:wrongsecret@localhost:143")
 
-    machine.succeed("sudo -ucyrus curl --fail --max-time 10 imap://cyrus:secret@localhost:143")
-    machine.fail("curl --fail --max-time 10 imap://cyrus:wrongsecret@localhost:143")
-    machine.fail("curl --fail --max-time 10 -X PROPFIND -H 'Depth: 1' 'http://localhost/dav/addressbooks/user/cyrus@localhost/Default'")
+    with subtest("Send and receive mail"):
+        server.succeed("prepare-mailbox")
+        server.succeed("sudo -ualice send-testmail")
+        assert "Hello world!" in server.wait_until_succeeds("curl --user bob:secret --url 'imap://localhost/INBOX;UID=1'")
   '';
 }
