From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/movim: rename to prosody-nginx to be clearer
Date: Tue, 25 Feb 2025 15:04:43 +0000
Message-ID: <385040.patch.d00a5703d92f@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040/commits/d00a5703d92f3f78099d4a45b8a93086b2d8b1e0
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/movim/default.nix       |   2 +-
 nixos/tests/web-apps/movim/prosody-nginx.nix | 110 +++++++++++++++++++
 nixos/tests/web-apps/movim/standard.nix      | 110 -------------------
 3 files changed, 111 insertions(+), 111 deletions(-)
 create mode 100644 nixos/tests/web-apps/movim/prosody-nginx.nix
 delete mode 100644 nixos/tests/web-apps/movim/standard.nix

diff --git a/nixos/tests/web-apps/movim/default.nix b/nixos/tests/web-apps/movim/default.nix
index b7c253130861..af77ae04e26a 100644
--- a/nixos/tests/web-apps/movim/default.nix
+++ b/nixos/tests/web-apps/movim/default.nix
@@ -11,5 +11,5 @@ let
   ];
 in
 {
-  standard = handleTestOn supportedSystems ./standard.nix { inherit system; };
+  prosody-nginx = handleTestOn supportedSystems ./prosody-nginx.nix { inherit system; };
 }
diff --git a/nixos/tests/web-apps/movim/prosody-nginx.nix b/nixos/tests/web-apps/movim/prosody-nginx.nix
new file mode 100644
index 000000000000..e82de334149a
--- /dev/null
+++ b/nixos/tests/web-apps/movim/prosody-nginx.nix
@@ -0,0 +1,110 @@
+import ../../make-test-python.nix (
+  { lib, pkgs, ... }:
+
+  let
+    movim = {
+      domain = "movim.local";
+      info = "No ToS in tests";
+      description = "NixOS testing server";
+    };
+    prosody = {
+      domain = "prosody.local";
+      admin = rec {
+        JID = "${username}@${prosody.domain}";
+        username = "romeo";
+        password = "juliet";
+      };
+    };
+  in
+  {
+    name = "movim-prosody-nginx";
+
+    meta = {
+      maintainers = with pkgs.lib.maintainers; [ toastal ];
+    };
+
+    nodes = {
+      server =
+        { pkgs, ... }:
+        {
+          services.movim = {
+            inherit (movim) domain;
+            enable = true;
+            verbose = true;
+            podConfig = {
+              inherit (movim) description info;
+              xmppdomain = prosody.domain;
+            };
+            nginx = { };
+          };
+
+          services.prosody = {
+            enable = true;
+            xmppComplianceSuite = false;
+            disco_items = [
+              {
+                url = "upload.${prosody.domain}";
+                description = "File Uploads";
+              }
+            ];
+            virtualHosts."${prosody.domain}" = {
+              inherit (prosody) domain;
+              enabled = true;
+              extraConfig = ''
+                Component "pubsub.${prosody.domain}" "pubsub"
+                    pubsub_max_items = 10000
+                    expose_publisher = true
+
+                Component "upload.${prosody.domain}" "http_file_share"
+                    http_external_url = "http://upload.${prosody.domain}"
+                    http_file_share_expires_after = 300 * 24 * 60 * 60
+                    http_file_share_size_limit = 1024 * 1024 * 1024
+                    http_file_share_daily_quota = 4 * 1024 * 1024 * 1024
+              '';
+            };
+            extraConfig = ''
+              pep_max_items = 10000
+
+              http_paths = {
+                  file_share = "/";
+              }
+            '';
+          };
+
+          networking.extraHosts = ''
+            127.0.0.1 ${movim.domain}
+            127.0.0.1 ${prosody.domain}
+          '';
+        };
+    };
+
+    testScript = # python
+      ''
+        server.wait_for_unit("phpfpm-movim.service")
+        server.wait_for_unit("nginx.service")
+        server.wait_for_open_port(80)
+
+        server.wait_for_unit("prosody.service")
+        server.succeed('prosodyctl status | grep "Prosody is running"')
+        server.succeed("prosodyctl register ${prosody.admin.username} ${prosody.domain} ${prosody.admin.password}")
+
+        server.wait_for_unit("movim.service")
+
+        # Test unauthenticated
+        server.fail("curl -L --fail-with-body --max-redirs 0 http://${movim.domain}/chat")
+
+        # Test basic Websocket
+        server.succeed("echo \"\" | ${lib.getExe pkgs.websocat} 'ws://${movim.domain}/ws/?path=login&offset=0' --origin 'http://${movim.domain}'")
+
+        # Test login + create cookiejar
+        login_html = server.succeed("curl --fail-with-body -c /tmp/cookies http://${movim.domain}/login")
+        assert "${movim.description}" in login_html
+        assert "${movim.info}" in login_html
+
+        # Test authentication POST
+        server.succeed("curl --fail-with-body -b /tmp/cookies -X POST --data-urlencode 'username=${prosody.admin.JID}' --data-urlencode 'password=${prosody.admin.password}' http://${movim.domain}/login")
+
+        server.succeed("curl -L --fail-with-body --max-redirs 1 -b /tmp/cookies http://${movim.domain}/chat")
+      '';
+  }
+)
diff --git a/nixos/tests/web-apps/movim/standard.nix b/nixos/tests/web-apps/movim/standard.nix
deleted file mode 100644
index 1207000b922b..000000000000
--- a/nixos/tests/web-apps/movim/standard.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-import ../../make-test-python.nix (
-  { lib, pkgs, ... }:
-
-  let
-    movim = {
-      domain = "movim.local";
-      info = "No ToS in tests";
-      description = "NixOS testing server";
-    };
-    xmpp = {
-      domain = "xmpp.local";
-      admin = rec {
-        JID = "${username}@${xmpp.domain}";
-        username = "romeo";
-        password = "juliet";
-      };
-    };
-  in
-  {
-    name = "movim-standard";
-
-    meta = {
-      maintainers = with pkgs.lib.maintainers; [ toastal ];
-    };
-
-    nodes = {
-      server =
-        { pkgs, ... }:
-        {
-          services.movim = {
-            inherit (movim) domain;
-            enable = true;
-            verbose = true;
-            podConfig = {
-              inherit (movim) description info;
-              xmppdomain = xmpp.domain;
-            };
-            nginx = { };
-          };
-
-          services.prosody = {
-            enable = true;
-            xmppComplianceSuite = false;
-            disco_items = [
-              {
-                url = "upload.${xmpp.domain}";
-                description = "File Uploads";
-              }
-            ];
-            virtualHosts."${xmpp.domain}" = {
-              inherit (xmpp) domain;
-              enabled = true;
-              extraConfig = ''
-                Component "pubsub.${xmpp.domain}" "pubsub"
-                    pubsub_max_items = 10000
-                    expose_publisher = true
-
-                Component "upload.${xmpp.domain}" "http_file_share"
-                    http_external_url = "http://upload.${xmpp.domain}"
-                    http_file_share_expires_after = 300 * 24 * 60 * 60
-                    http_file_share_size_limit = 1024 * 1024 * 1024
-                    http_file_share_daily_quota = 4 * 1024 * 1024 * 1024
-              '';
-            };
-            extraConfig = ''
-              pep_max_items = 10000
-
-              http_paths = {
-                  file_share = "/";
-              }
-            '';
-          };
-
-          networking.extraHosts = ''
-            127.0.0.1 ${movim.domain}
-            127.0.0.1 ${xmpp.domain}
-          '';
-        };
-    };
-
-    testScript = # python
-      ''
-        server.wait_for_unit("phpfpm-movim.service")
-        server.wait_for_unit("nginx.service")
-        server.wait_for_open_port(80)
-
-        server.wait_for_unit("prosody.service")
-        server.succeed('prosodyctl status | grep "Prosody is running"')
-        server.succeed("prosodyctl register ${xmpp.admin.username} ${xmpp.domain} ${xmpp.admin.password}")
-
-        server.wait_for_unit("movim.service")
-
-        # Test unauthenticated
-        server.fail("curl -L --fail-with-body --max-redirs 0 http://${movim.domain}/chat")
-
-        # Test basic Websocket
-        server.succeed("echo \"\" | ${lib.getExe pkgs.websocat} 'ws://${movim.domain}/ws/?path=login&offset=0' --origin 'http://${movim.domain}'")
-
-        # Test login + create cookiejar
-        login_html = server.succeed("curl --fail-with-body -c /tmp/cookies http://${movim.domain}/login")
-        assert "${movim.description}" in login_html
-        assert "${movim.info}" in login_html
-
-        # Test authentication POST
-        server.succeed("curl --fail-with-body -b /tmp/cookies -X POST --data-urlencode 'username=${xmpp.admin.JID}' --data-urlencode 'password=${xmpp.admin.password}' http://${movim.domain}/login")
-
-        server.succeed("curl -L --fail-with-body --max-redirs 1 -b /tmp/cookies http://${movim.domain}/chat")
-      '';
-  }
-)
