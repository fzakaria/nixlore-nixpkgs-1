From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/logrotate: nixfmt
Date: Mon, 30 Sep 2024 09:02:11 +0000
Message-ID: <345466.patch.1b34407a92b1@nixpkgs.nixlore.dev>
In-Reply-To: <345466@nixpkgs.nixlore.dev>
References: <345466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345466/commits/1b34407a92b152e73067e79d9aea2ff45835cf65
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/logrotate.nix | 145 +++++++++++++++++++++-----------------
 1 file changed, 79 insertions(+), 66 deletions(-)

diff --git a/nixos/tests/logrotate.nix b/nixos/tests/logrotate.nix
index 8d5887abec94..1efbcc4cfed5 100644
--- a/nixos/tests/logrotate.nix
+++ b/nixos/tests/logrotate.nix
@@ -1,82 +1,94 @@
 # Test logrotate service works and is enabled by default
 
 let
-  importTest = { ... }: {
-    services.logrotate.settings.import = {
-      olddir = false;
+  importTest =
+    { ... }:
+    {
+      services.logrotate.settings.import = {
+        olddir = false;
+      };
     };
-  };
 
 in
 
-import ./make-test-python.nix ({ pkgs, ... }: rec {
-  name = "logrotate";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ martinetd ];
-  };
-
-  nodes = {
-    defaultMachine = { ... }: {
-      services.logrotate.enable = true;
-    };
-    failingMachine = { ... }: {
-      services.logrotate = {
-        enable = true;
-        configFile = pkgs.writeText "logrotate.conf" ''
-          # self-written config file
-          su notarealuser notagroupeither
-        '';
-      };
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  rec {
+    name = "logrotate";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ martinetd ];
     };
-    machine = { config, ... }: {
-      imports = [ importTest ];
 
-      services.logrotate = {
-        enable = true;
-        settings = {
-          # remove default frequency header and add another
-          header = {
-            frequency = null;
-            delaycompress = true;
-          };
-          # extra global setting... affecting nothing
-          last_line = {
-            global = true;
-            priority = 2000;
-            shred = true;
-          };
-          # using mail somewhere should add --mail to logrotate invocation
-          sendmail = {
-            mail = "user@domain.tld";
-          };
-          # postrotate should be suffixed by 'endscript'
-          postrotate = {
-            postrotate = "touch /dev/null";
-          };
-          # check checkConfig works as expected: there is nothing to check here
-          # except that the file build passes
-          checkConf = {
-            su = "root utmp";
-            createolddir = "0750 root utmp";
-            create = "root utmp";
-            "create " = "0750 root utmp";
-          };
-          # multiple paths should be aggregated
-          multipath = {
-            files = [ "file1" "file2" ];
+    nodes = {
+      defaultMachine =
+        { ... }:
+        {
+          services.logrotate.enable = true;
+        };
+      failingMachine =
+        { ... }:
+        {
+          services.logrotate = {
+            enable = true;
+            configFile = pkgs.writeText "logrotate.conf" ''
+              # self-written config file
+              su notarealuser notagroupeither
+            '';
           };
-          # overriding imported path should keep existing attributes
-          # (e.g. olddir is still set)
-          import = {
-            notifempty = true;
+        };
+      machine =
+        { config, ... }:
+        {
+          imports = [ importTest ];
+
+          services.logrotate = {
+            enable = true;
+            settings = {
+              # remove default frequency header and add another
+              header = {
+                frequency = null;
+                delaycompress = true;
+              };
+              # extra global setting... affecting nothing
+              last_line = {
+                global = true;
+                priority = 2000;
+                shred = true;
+              };
+              # using mail somewhere should add --mail to logrotate invocation
+              sendmail = {
+                mail = "user@domain.tld";
+              };
+              # postrotate should be suffixed by 'endscript'
+              postrotate = {
+                postrotate = "touch /dev/null";
+              };
+              # check checkConfig works as expected: there is nothing to check here
+              # except that the file build passes
+              checkConf = {
+                su = "root utmp";
+                createolddir = "0750 root utmp";
+                create = "root utmp";
+                "create " = "0750 root utmp";
+              };
+              # multiple paths should be aggregated
+              multipath = {
+                files = [
+                  "file1"
+                  "file2"
+                ];
+              };
+              # overriding imported path should keep existing attributes
+              # (e.g. olddir is still set)
+              import = {
+                notifempty = true;
+              };
+            };
           };
         };
-      };
     };
-  };
 
-  testScript =
-    ''
+    testScript = ''
       with subtest("whether logrotate works"):
           # we must rotate once first to create logrotate stamp
           defaultMachine.succeed("systemctl start logrotate.service")
@@ -130,4 +142,5 @@ import ./make-test-python.nix ({ pkgs, ... }: rec {
       machine.log(machine.execute("systemd-analyze security logrotate.service | grep -v ✓")[1])
 
     '';
-})
+  }
+)
