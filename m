From: "0x57e11a" <stella@lifeless.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/tests/stalwart: init 0.16 and 1.0
Date: Thu, 19 Nov 2026 12:04:40 +0000
Message-ID: <590402.patch.5450ed1a5646@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402/commits/5450ed1a564602959824b684293526d3348a2aac
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   4 +-
 nixos/tests/stalwart/0.15/stalwart-config.nix |  85 +++++++++++++
 nixos/tests/stalwart/0.15/stalwart.nix        |  85 +++++++++++++
 nixos/tests/stalwart/0.16/stalwart-config.nix | 114 ++++++++++++++++++
 nixos/tests/stalwart/0.16/stalwart.nix        |  89 ++++++++++++++
 nixos/tests/stalwart/1.0/stalwart-config.nix  | 114 ++++++++++++++++++
 nixos/tests/stalwart/1.0/stalwart.nix         |  89 ++++++++++++++
 nixos/tests/stalwart/stalwart-config.nix      |  85 -------------
 nixos/tests/stalwart/stalwart.nix             |  85 -------------
 9 files changed, 579 insertions(+), 171 deletions(-)
 create mode 100644 nixos/tests/stalwart/0.15/stalwart-config.nix
 create mode 100644 nixos/tests/stalwart/0.15/stalwart.nix
 create mode 100644 nixos/tests/stalwart/0.16/stalwart-config.nix
 create mode 100644 nixos/tests/stalwart/0.16/stalwart.nix
 create mode 100644 nixos/tests/stalwart/1.0/stalwart-config.nix
 create mode 100644 nixos/tests/stalwart/1.0/stalwart.nix
 delete mode 100644 nixos/tests/stalwart/stalwart-config.nix
 delete mode 100644 nixos/tests/stalwart/stalwart.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20e00e396f2c..e3e40cc71151 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1753,7 +1753,9 @@ in
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
   sssd-legacy-config = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-legacy-config.nix { };
   sstorytime = runTest ./sstorytime.nix;
-  stalwart = runTest ./stalwart/stalwart.nix;
+  stalwart0_15 = runTest ./stalwart/0.15/stalwart.nix;
+  stalwart0_16 = runTest ./stalwart/0.16/stalwart.nix;
+  stalwart1_0 = runTest ./stalwart/1.0/stalwart.nix;
   stardust-xr-atmosphere = runTest ./stardust-xr/atmosphere.nix;
   stardust-xr-flatland = runTest ./stardust-xr/flatland.nix;
   stargazer = runTest ./web-servers/stargazer.nix;
diff --git a/nixos/tests/stalwart/0.15/stalwart-config.nix b/nixos/tests/stalwart/0.15/stalwart-config.nix
new file mode 100644
index 000000000000..45a20ba173fd
--- /dev/null
+++ b/nixos/tests/stalwart/0.15/stalwart-config.nix
@@ -0,0 +1,85 @@
+{ pkgs, lib, ... }:
+
+let
+  certs = import ../../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{
+  security.pki.certificateFiles = [ certs.ca.cert ];
+
+  services.stalwart = {
+    enable = true;
+    package = pkgs.stalwart_0_15;
+
+    stateVersion = lib.trivial.release; # Only for the test; please don't do in production
+
+    settings = {
+      server.hostname = domain;
+
+      certificate."snakeoil" = {
+        cert = "%{file:${certs.${domain}.cert}}%";
+        private-key = "%{file:${certs.${domain}.key}}%";
+      };
+
+      server.tls = {
+        certificate = "snakeoil";
+        enable = true;
+        implicit = false;
+      };
+
+      server.listener = {
+        "smtp-submission" = {
+          bind = [ "[::]:587" ];
+          protocol = "smtp";
+        };
+
+        "imap" = {
+          bind = [ "[::]:143" ];
+          protocol = "imap";
+        };
+
+        "http" = {
+          bind = [ "[::]:80" ];
+          protocol = "http";
+        };
+      };
+
+      session.auth.mechanisms = "[plain]";
+      session.auth.directory = "'in-memory'";
+      storage.directory = "in-memory";
+
+      storage.data = "rocksdb";
+      storage.fts = "rocksdb";
+      storage.blob = "rocksdb";
+      storage.lookup = "rocksdb";
+
+      session.rcpt.directory = "'in-memory'";
+      queue.strategy.route = "'local'";
+
+      store."rocksdb" = {
+        type = "rocksdb";
+        path = "/var/lib/stalwart/data";
+        compression = "lz4";
+      };
+
+      directory."in-memory" = {
+        type = "memory";
+        principals = [
+          {
+            class = "individual";
+            name = "alice";
+            secret = "foobar";
+            email = [ "alice@${domain}" ];
+          }
+          {
+            class = "individual";
+            name = "bob";
+            secret = "foobar";
+            email = [ "bob@${domain}" ];
+          }
+        ];
+      };
+    };
+  };
+
+}
diff --git a/nixos/tests/stalwart/0.15/stalwart.nix b/nixos/tests/stalwart/0.15/stalwart.nix
new file mode 100644
index 000000000000..75bf530614d9
--- /dev/null
+++ b/nixos/tests/stalwart/0.15/stalwart.nix
@@ -0,0 +1,85 @@
+# Rudimentary test checking that the Stalwart server can:
+# - receive some message through SMTP submission, then
+# - serve this message through IMAP.
+
+let
+  certs = import ../../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{ lib, ... }:
+{
+  name = "stalwart-0.15";
+
+  nodes.main =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./stalwart-config.nix
+      ];
+
+      environment.systemPackages = [
+        (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
+          from smtplib import SMTP
+
+          with SMTP('localhost', 587) as smtp:
+              smtp.starttls()
+              smtp.login('alice', 'foobar')
+              smtp.sendmail(
+                  'alice@${domain}',
+                  'bob@${domain}',
+                  """
+                      From: alice@${domain}
+                      To: bob@${domain}
+                      Subject: Some test message
+
+                      This is a test message.
+                  """.strip()
+              )
+        '')
+
+        (pkgs.writers.writePython3Bin "test-imap-read" { } ''
+          from imaplib import IMAP4
+
+          with IMAP4('localhost') as imap:
+              imap.starttls()
+              status, [caps] = imap.login('bob', 'foobar')
+              assert status == 'OK'
+              imap.select()
+              status, [ref] = imap.search(None, 'ALL')
+              assert status == 'OK'
+              [msgId] = ref.split()
+              status, msg = imap.fetch(msgId, 'BODY[TEXT]')
+              assert status == 'OK'
+              assert msg[0][1].strip() == b'This is a test message.'
+        '')
+      ];
+    };
+
+  testScript = # python
+    ''
+      main.wait_for_unit("stalwart.service")
+      main.wait_for_open_port(587)
+      main.wait_for_open_port(143)
+      main.wait_for_open_port(80)
+
+      main.succeed("test-smtp-submission")
+
+      # restart stalwart to test rocksdb compaction of existing database
+      main.succeed("systemctl restart stalwart.service")
+      main.wait_for_open_port(587)
+      main.wait_for_open_port(143)
+      main.wait_for_open_port(80)
+
+      main.succeed("test-imap-read")
+
+      main.succeed("test -d /var/cache/stalwart-mail/STALWART_WEBADMIN || test -d /var/cache/stalwart/STALWART_WEBADMIN")
+      main.succeed("curl --fail http://localhost")
+    '';
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      happysalada
+      onny
+    ];
+  };
+}
diff --git a/nixos/tests/stalwart/0.16/stalwart-config.nix b/nixos/tests/stalwart/0.16/stalwart-config.nix
new file mode 100644
index 000000000000..ca5b7e59c1df
--- /dev/null
+++ b/nixos/tests/stalwart/0.16/stalwart-config.nix
@@ -0,0 +1,114 @@
+{ lib, pkgs, ... }:
+
+let
+  certs = import ../../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{
+  security.pki.certificateFiles = [ certs.ca.cert ];
+
+  services.stalwart =
+    let
+      variant = type: value: { "@type" = type; } // value;
+    in
+    {
+      enable = true;
+      package = pkgs.stalwart_0_16;
+      openFirewall = true;
+      admin = {
+        enable = true;
+        username = "fallback_admin";
+      };
+      credentials = {
+        fallback_admin = toString (pkgs.writeText "super_secret_admin_password_file" "hunter2");
+      };
+      url = "http://${domain}/";
+      stateVersion = lib.trivial.release; # Only for the test; please don't do in production
+
+      provision = {
+        enable = true;
+        urls = [ "http://machine:8080" ];
+
+        singletons = {
+          SystemSettings = {
+            defaultHostname = domain;
+            defaultDomainId = "#main-domain";
+          };
+          # specific patches for the test VM environment
+          DnsResolver = variant "Cloudflare" { };
+          SpamPyzor.enable = false;
+        };
+        objects = {
+          NetworkListener = {
+            reconcile = true;
+            match = [ "name" ];
+            objects =
+              let
+                listener = name: protocol: port: tlsImplicit: {
+                  inherit name protocol tlsImplicit;
+                  bind = [ "[::]:${toString port}" ];
+                };
+              in
+              {
+                management-http = listener "management" "http" 8080 false;
+                smtp-relay = listener "relay" "smtp" 25 false;
+                smtp-submission = listener "submission" "smtp" 465 true;
+                imap = listener "imap" "imap" 993 true;
+                pop3 = listener "pop3" "pop3" 995 true;
+                sieve = listener "sieve" "manageSieve" 4190 false;
+              };
+          };
+          Domain = {
+            reconcile = true;
+            match = [ "name" ];
+            objects = {
+              main-domain =
+                let
+                  manual = variant "Manual" { };
+                in
+                {
+                  name = domain;
+
+                  # certs are fake, dns isnt real, and dkim is unchecked
+                  certificateManagement = manual;
+                  dnsManagement = manual;
+                  dkimManagement = manual;
+                };
+            };
+          };
+          Account = {
+            reconcile = true;
+            match = [ "name" ];
+            objects = {
+              user-alice = variant "User" {
+                name = "alice";
+                domainId = "#main-domain";
+                credentials = [
+                  # would've gone with foobar, but stalwart rejects it because it's too short, and is too similar to common passwords. keysamash + number + digit to be safe
+                  (variant "Password" { secret = "Aslkjfvnskdjfbn1!"; })
+                ];
+              };
+              user-bob = variant "User" {
+                name = "bob";
+                domainId = "#main-domain";
+                credentials = [
+                  (variant "Password" { secret = "Ogisdhlbjknsgfbn1!"; })
+                ];
+              };
+            };
+          };
+          Tracer = {
+            reconcile = true;
+            match = [ "@type" ];
+            objects = {
+              journal = variant "Journal" {
+                enable = true;
+                level = "debug";
+              };
+            };
+          };
+        };
+      };
+    };
+
+}
diff --git a/nixos/tests/stalwart/0.16/stalwart.nix b/nixos/tests/stalwart/0.16/stalwart.nix
new file mode 100644
index 000000000000..d7d8106b10e5
--- /dev/null
+++ b/nixos/tests/stalwart/0.16/stalwart.nix
@@ -0,0 +1,89 @@
+# Rudimentary test checking that the Stalwart server can:
+# - receive some message through SMTP submission, then
+# - serve this message through IMAP.
+
+let
+  certs = import ../../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{ lib, ... }:
+{
+  name = "stalwart-0.16";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./stalwart-config.nix
+      ];
+
+      environment.systemPackages = [
+        (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
+          from smtplib import SMTP_SSL
+
+          with SMTP_SSL("localhost", 465) as smtp:
+              smtp.set_debuglevel(1)
+              smtp.login("alice", "Aslkjfvnskdjfbn1!")
+              smtp.sendmail(
+                  "alice@${domain}",
+                  "bob@${domain}",
+                  """
+                      From: alice@${domain}
+                      To: bob@${domain}
+                      Subject: Some test message
+
+                      This is a test message.
+                  """.strip()
+              )
+        '')
+
+        (pkgs.writers.writePython3Bin "test-imap-read" { } ''
+          from imaplib import IMAP4_SSL
+
+          with IMAP4_SSL('localhost') as imap:
+              status, [caps] = imap.login('bob', 'Ogisdhlbjknsgfbn1!')
+              assert status == 'OK'
+              imap.select()
+              status, [ref] = imap.search(None, 'ALL')
+              assert status == 'OK'
+              [msgId] = ref.split()
+              status, msg = imap.fetch(msgId, 'BODY[TEXT]')
+              assert status == 'OK'
+              assert msg[0][1].strip() == b'This is a test message.'
+        '')
+      ];
+    };
+
+  interactive.sshBackdoor.enable = true;
+
+  testScript = # python
+    ''
+      def wait_for_ports():
+        machine.wait_for_open_port(8080)
+        machine.wait_for_open_port(25)
+        machine.wait_for_open_port(465)
+        machine.wait_for_open_port(993)
+        machine.wait_for_open_port(995)
+        machine.wait_for_open_port(4190)
+
+      machine.wait_for_unit("stalwart.service")
+      machine.succeed("systemctl start stalwart-provision.service")
+      wait_for_ports()
+
+      machine.succeed("test-smtp-submission")
+
+      # restart stalwart to test rocksdb compaction of existing database
+      machine.succeed("systemctl restart stalwart.service")
+      wait_for_ports()
+
+      machine.succeed("test-imap-read")
+
+      machine.succeed("curl --fail http://localhost:8080")
+    '';
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      hexstella
+    ];
+  };
+}
diff --git a/nixos/tests/stalwart/1.0/stalwart-config.nix b/nixos/tests/stalwart/1.0/stalwart-config.nix
new file mode 100644
index 000000000000..4d990604144b
--- /dev/null
+++ b/nixos/tests/stalwart/1.0/stalwart-config.nix
@@ -0,0 +1,114 @@
+{ lib, pkgs, ... }:
+
+let
+  certs = import ../../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{
+  security.pki.certificateFiles = [ certs.ca.cert ];
+
+  services.stalwart =
+    let
+      variant = type: value: { "@type" = type; } // value;
+    in
+    {
+      enable = true;
+      package = pkgs.stalwart_1;
+      openFirewall = true;
+      admin = {
+        enable = true;
+        username = "fallback_admin";
+      };
+      credentials = {
+        fallback_admin = toString (pkgs.writeText "super_secret_admin_password_file" "hunter2");
+      };
+      url = "http://${domain}/";
+      stateVersion = lib.trivial.release; # Only for the test; please don't do in production
+
+      provision = {
+        enable = true;
+        urls = [ "http://localhost:8080" ];
+
+        singletons = {
+          SystemSettings = {
+            defaultHostname = domain;
+            defaultDomainId = "#main-domain";
+          };
+          # specific patches for the test VM environment
+          DnsResolver = variant "Cloudflare" { };
+          SpamPyzor.enable = false;
+        };
+        objects = {
+          NetworkListener = {
+            reconcile = true;
+            match = [ "name" ];
+            objects =
+              let
+                listener = name: protocol: port: implicitTls: {
+                  inherit name protocol implicitTls;
+                  bind = [ "[::]:${toString port}" ];
+                };
+              in
+              {
+                management-http = listener "management" "http" 8080 false;
+                smtp-relay = listener "relay" "smtp" 25 false;
+                smtp-submission = listener "submission" "smtp" 465 true;
+                imap = listener "imap" "imap" 993 true;
+                pop3 = listener "pop3" "pop3" 995 true;
+                sieve = listener "sieve" "manageSieve" 4190 false;
+              };
+          };
+          Domain = {
+            reconcile = true;
+            match = [ "name" ];
+            objects = {
+              main-domain =
+                let
+                  manual = variant "Manual" { };
+                in
+                {
+                  name = domain;
+
+                  # certs are fake, dns isnt real, and dkim is unchecked
+                  certificateManagement = manual;
+                  dnsManagement = manual;
+                  dkimManagement = manual;
+                };
+            };
+          };
+          Account = {
+            reconcile = true;
+            match = [ "name" ];
+            objects = {
+              user-alice = variant "User" {
+                name = "alice";
+                domainId = "#main-domain";
+                credentials = [
+                  # would've gone with foobar, but stalwart rejects it because it's too short, and is too similar to common passwords. keysamash + number + digit to be safe
+                  (variant "Password" { secret = "Aslkjfvnskdjfbn1!"; })
+                ];
+              };
+              user-bob = variant "User" {
+                name = "bob";
+                domainId = "#main-domain";
+                credentials = [
+                  (variant "Password" { secret = "Ogisdhlbjknsgfbn1!"; })
+                ];
+              };
+            };
+          };
+          Tracer = {
+            reconcile = true;
+            match = [ "@type" ];
+            objects = {
+              journal = variant "Journal" {
+                enable = true;
+                level = "debug";
+              };
+            };
+          };
+        };
+      };
+    };
+
+}
diff --git a/nixos/tests/stalwart/1.0/stalwart.nix b/nixos/tests/stalwart/1.0/stalwart.nix
new file mode 100644
index 000000000000..760b9f52b0af
--- /dev/null
+++ b/nixos/tests/stalwart/1.0/stalwart.nix
@@ -0,0 +1,89 @@
+# Rudimentary test checking that the Stalwart server can:
+# - receive some message through SMTP submission, then
+# - serve this message through IMAP.
+
+let
+  certs = import ../../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{ lib, ... }:
+{
+  name = "stalwart-1.0";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./stalwart-config.nix
+      ];
+
+      environment.systemPackages = [
+        (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
+          from smtplib import SMTP_SSL
+
+          with SMTP_SSL("localhost", 465) as smtp:
+              smtp.set_debuglevel(1)
+              smtp.login("alice", "Aslkjfvnskdjfbn1!")
+              smtp.sendmail(
+                  "alice@${domain}",
+                  "bob@${domain}",
+                  """
+                      From: alice@${domain}
+                      To: bob@${domain}
+                      Subject: Some test message
+
+                      This is a test message.
+                  """.strip()
+              )
+        '')
+
+        (pkgs.writers.writePython3Bin "test-imap-read" { } ''
+          from imaplib import IMAP4_SSL
+
+          with IMAP4_SSL('localhost') as imap:
+              status, [caps] = imap.login('bob', 'Ogisdhlbjknsgfbn1!')
+              assert status == 'OK'
+              imap.select()
+              status, [ref] = imap.search(None, 'ALL')
+              assert status == 'OK'
+              [msgId] = ref.split()
+              status, msg = imap.fetch(msgId, 'BODY[TEXT]')
+              assert status == 'OK'
+              assert msg[0][1].strip() == b'This is a test message.'
+        '')
+      ];
+    };
+
+  interactive.sshBackdoor.enable = true;
+
+  testScript = # python
+    ''
+      def wait_for_ports():
+        machine.wait_for_open_port(8080)
+        machine.wait_for_open_port(25)
+        machine.wait_for_open_port(465)
+        machine.wait_for_open_port(993)
+        machine.wait_for_open_port(995)
+        machine.wait_for_open_port(4190)
+
+      machine.wait_for_unit("stalwart.service")
+      machine.succeed("systemctl start stalwart-provision.service")
+      wait_for_ports()
+
+      machine.succeed("test-smtp-submission")
+
+      # restart stalwart to test rocksdb compaction of existing database
+      machine.succeed("systemctl restart stalwart.service")
+      wait_for_ports()
+
+      machine.succeed("test-imap-read")
+
+      machine.succeed("curl --fail http://localhost:8080")
+    '';
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      hexstella
+    ];
+  };
+}
diff --git a/nixos/tests/stalwart/stalwart-config.nix b/nixos/tests/stalwart/stalwart-config.nix
deleted file mode 100644
index c3c64f4a6876..000000000000
--- a/nixos/tests/stalwart/stalwart-config.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{ pkgs, lib, ... }:
-
-let
-  certs = import ../common/acme/server/snakeoil-certs.nix;
-  domain = certs.domain;
-in
-{
-  security.pki.certificateFiles = [ certs.ca.cert ];
-
-  services.stalwart = {
-    enable = true;
-    package = pkgs.stalwart_0_15;
-
-    stateVersion = lib.trivial.release; # Only for the test; please don't do in production
-
-    settings = {
-      server.hostname = domain;
-
-      certificate."snakeoil" = {
-        cert = "%{file:${certs.${domain}.cert}}%";
-        private-key = "%{file:${certs.${domain}.key}}%";
-      };
-
-      server.tls = {
-        certificate = "snakeoil";
-        enable = true;
-        implicit = false;
-      };
-
-      server.listener = {
-        "smtp-submission" = {
-          bind = [ "[::]:587" ];
-          protocol = "smtp";
-        };
-
-        "imap" = {
-          bind = [ "[::]:143" ];
-          protocol = "imap";
-        };
-
-        "http" = {
-          bind = [ "[::]:80" ];
-          protocol = "http";
-        };
-      };
-
-      session.auth.mechanisms = "[plain]";
-      session.auth.directory = "'in-memory'";
-      storage.directory = "in-memory";
-
-      storage.data = "rocksdb";
-      storage.fts = "rocksdb";
-      storage.blob = "rocksdb";
-      storage.lookup = "rocksdb";
-
-      session.rcpt.directory = "'in-memory'";
-      queue.strategy.route = "'local'";
-
-      store."rocksdb" = {
-        type = "rocksdb";
-        path = "/var/lib/stalwart/data";
-        compression = "lz4";
-      };
-
-      directory."in-memory" = {
-        type = "memory";
-        principals = [
-          {
-            class = "individual";
-            name = "alice";
-            secret = "foobar";
-            email = [ "alice@${domain}" ];
-          }
-          {
-            class = "individual";
-            name = "bob";
-            secret = "foobar";
-            email = [ "bob@${domain}" ];
-          }
-        ];
-      };
-    };
-  };
-
-}
diff --git a/nixos/tests/stalwart/stalwart.nix b/nixos/tests/stalwart/stalwart.nix
deleted file mode 100644
index dd47543eea90..000000000000
--- a/nixos/tests/stalwart/stalwart.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-# Rudimentary test checking that the Stalwart server can:
-# - receive some message through SMTP submission, then
-# - serve this message through IMAP.
-
-let
-  certs = import ../common/acme/server/snakeoil-certs.nix;
-  domain = certs.domain;
-in
-{ lib, ... }:
-{
-  name = "stalwart";
-
-  nodes.main =
-    { pkgs, ... }:
-    {
-      imports = [
-        ./stalwart-config.nix
-      ];
-
-      environment.systemPackages = [
-        (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
-          from smtplib import SMTP
-
-          with SMTP('localhost', 587) as smtp:
-              smtp.starttls()
-              smtp.login('alice', 'foobar')
-              smtp.sendmail(
-                  'alice@${domain}',
-                  'bob@${domain}',
-                  """
-                      From: alice@${domain}
-                      To: bob@${domain}
-                      Subject: Some test message
-
-                      This is a test message.
-                  """.strip()
-              )
-        '')
-
-        (pkgs.writers.writePython3Bin "test-imap-read" { } ''
-          from imaplib import IMAP4
-
-          with IMAP4('localhost') as imap:
-              imap.starttls()
-              status, [caps] = imap.login('bob', 'foobar')
-              assert status == 'OK'
-              imap.select()
-              status, [ref] = imap.search(None, 'ALL')
-              assert status == 'OK'
-              [msgId] = ref.split()
-              status, msg = imap.fetch(msgId, 'BODY[TEXT]')
-              assert status == 'OK'
-              assert msg[0][1].strip() == b'This is a test message.'
-        '')
-      ];
-    };
-
-  testScript = # python
-    ''
-      main.wait_for_unit("stalwart.service")
-      main.wait_for_open_port(587)
-      main.wait_for_open_port(143)
-      main.wait_for_open_port(80)
-
-      main.succeed("test-smtp-submission")
-
-      # restart stalwart to test rocksdb compaction of existing database
-      main.succeed("systemctl restart stalwart.service")
-      main.wait_for_open_port(587)
-      main.wait_for_open_port(143)
-      main.wait_for_open_port(80)
-
-      main.succeed("test-imap-read")
-
-      main.succeed("test -d /var/cache/stalwart-mail/STALWART_WEBADMIN || test -d /var/cache/stalwart/STALWART_WEBADMIN")
-      main.succeed("curl --fail http://localhost")
-    '';
-
-  meta = {
-    maintainers = with lib.maintainers; [
-      happysalada
-      onny
-    ];
-  };
-}
