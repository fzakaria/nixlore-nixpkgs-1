From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/movim: move to runTest
Date: Tue, 25 Feb 2025 15:04:44 +0000
Message-ID: <385040.patch.585b1bbffa5c@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040/commits/585b1bbffa5c90df3a9c36a7dcb04e8f8c2753d3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                    |   2 +-
 nixos/tests/web-apps/movim/default.nix       |  16 +-
 nixos/tests/web-apps/movim/prosody-nginx.nix | 185 ++++++++++---------
 3 files changed, 99 insertions(+), 104 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 40b540b28b6c..8f2531b695b3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -803,7 +803,7 @@ in
   morty = handleTest ./morty.nix { };
   mosquitto = handleTest ./mosquitto.nix { };
   moosefs = handleTest ./moosefs.nix { };
-  movim = discoverTests (import ./web-apps/movim { inherit handleTestOn; });
+  movim = import ./web-apps/movim { inherit recurseIntoAttrs runTest; };
   mpd = handleTest ./mpd.nix { };
   mpv = handleTest ./mpv.nix { };
   mtp = handleTest ./mtp.nix { };
diff --git a/nixos/tests/web-apps/movim/default.nix b/nixos/tests/web-apps/movim/default.nix
index af77ae04e26a..b9d273f2c5eb 100644
--- a/nixos/tests/web-apps/movim/default.nix
+++ b/nixos/tests/web-apps/movim/default.nix
@@ -1,15 +1,5 @@
-{
-  system ? builtins.currentSystem,
-  handleTestOn,
-}:
+{ recurseIntoAttrs, runTest }:
 
-let
-  supportedSystems = [
-    "x86_64-linux"
-    "i686-linux"
-    "aarch64-linux"
-  ];
-in
-{
-  prosody-nginx = handleTestOn supportedSystems ./prosody-nginx.nix { inherit system; };
+recurseIntoAttrs {
+  prosody-nginx = runTest ./prosody-nginx.nix;
 }
diff --git a/nixos/tests/web-apps/movim/prosody-nginx.nix b/nixos/tests/web-apps/movim/prosody-nginx.nix
index e82de334149a..5477a46a17c8 100644
--- a/nixos/tests/web-apps/movim/prosody-nginx.nix
+++ b/nixos/tests/web-apps/movim/prosody-nginx.nix
@@ -1,110 +1,115 @@
-import ../../make-test-python.nix (
-  { lib, pkgs, ... }:
-
-  let
-    movim = {
-      domain = "movim.local";
-      info = "No ToS in tests";
-      description = "NixOS testing server";
-    };
-    prosody = {
-      domain = "prosody.local";
-      admin = rec {
-        JID = "${username}@${prosody.domain}";
-        username = "romeo";
-        password = "juliet";
-      };
-    };
-  in
-  {
-    name = "movim-prosody-nginx";
+{ lib, ... }:
 
-    meta = {
-      maintainers = with pkgs.lib.maintainers; [ toastal ];
+let
+  movim = {
+    domain = "movim.local";
+    port = 8080;
+    info = "No ToS in tests";
+    description = "NixOS testing server";
+  };
+  prosody = {
+    domain = "prosody.local";
+    admin = rec {
+      JID = "${username}@${prosody.domain}";
+      username = "romeo";
+      password = "juliet";
     };
+  };
+in
+{
+  name = "movim-prosody-nginx";
+
+  meta = {
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+
+  nodes = {
+    server =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [
+          # For testing
+          pkgs.websocat
+        ];
 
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
-              xmppdomain = prosody.domain;
-            };
-            nginx = { };
+        services.movim = {
+          inherit (movim) domain port;
+          enable = true;
+          verbose = true;
+          podConfig = {
+            inherit (movim) description info;
+            xmppdomain = prosody.domain;
           };
+          nginx = { };
+        };
 
-          services.prosody = {
-            enable = true;
-            xmppComplianceSuite = false;
-            disco_items = [
-              {
-                url = "upload.${prosody.domain}";
-                description = "File Uploads";
-              }
-            ];
-            virtualHosts."${prosody.domain}" = {
-              inherit (prosody) domain;
-              enabled = true;
-              extraConfig = ''
-                Component "pubsub.${prosody.domain}" "pubsub"
-                    pubsub_max_items = 10000
-                    expose_publisher = true
-
-                Component "upload.${prosody.domain}" "http_file_share"
-                    http_external_url = "http://upload.${prosody.domain}"
-                    http_file_share_expires_after = 300 * 24 * 60 * 60
-                    http_file_share_size_limit = 1024 * 1024 * 1024
-                    http_file_share_daily_quota = 4 * 1024 * 1024 * 1024
-              '';
-            };
+        services.prosody = {
+          enable = true;
+          xmppComplianceSuite = false;
+          disco_items = [
+            {
+              url = "upload.${prosody.domain}";
+              description = "File Uploads";
+            }
+          ];
+          virtualHosts."${prosody.domain}" = {
+            inherit (prosody) domain;
+            enabled = true;
             extraConfig = ''
-              pep_max_items = 10000
+              Component "pubsub.${prosody.domain}" "pubsub"
+                  pubsub_max_items = 10000
+                  expose_publisher = true
 
-              http_paths = {
-                  file_share = "/";
-              }
+              Component "upload.${prosody.domain}" "http_file_share"
+                  http_external_url = "http://upload.${prosody.domain}"
+                  http_file_share_expires_after = 300 * 24 * 60 * 60
+                  http_file_share_size_limit = 1024 * 1024 * 1024
+                  http_file_share_daily_quota = 4 * 1024 * 1024 * 1024
             '';
           };
+          extraConfig = ''
+            pep_max_items = 10000
 
-          networking.extraHosts = ''
-            127.0.0.1 ${movim.domain}
-            127.0.0.1 ${prosody.domain}
+            http_paths = {
+                file_share = "/";
+            }
           '';
         };
-    };
 
-    testScript = # python
-      ''
-        server.wait_for_unit("phpfpm-movim.service")
-        server.wait_for_unit("nginx.service")
-        server.wait_for_open_port(80)
+        networking.extraHosts = ''
+          127.0.0.1 ${movim.domain}
+          127.0.0.1 ${prosody.domain}
+        '';
+      };
+  };
+
+  testScript = # python
+    ''
+      server.wait_for_unit("phpfpm-movim.service")
+      server.wait_for_unit("nginx.service")
+      server.wait_for_open_port(${builtins.toString movim.port})
+      server.wait_for_open_port(80)
 
-        server.wait_for_unit("prosody.service")
-        server.succeed('prosodyctl status | grep "Prosody is running"')
-        server.succeed("prosodyctl register ${prosody.admin.username} ${prosody.domain} ${prosody.admin.password}")
+      server.wait_for_unit("prosody.service")
+      server.succeed('prosodyctl status | grep "Prosody is running"')
+      server.succeed("prosodyctl register ${prosody.admin.username} ${prosody.domain} ${prosody.admin.password}")
 
-        server.wait_for_unit("movim.service")
+      server.wait_for_unit("movim.service")
 
-        # Test unauthenticated
-        server.fail("curl -L --fail-with-body --max-redirs 0 http://${movim.domain}/chat")
+      # Test unauthenticated
+      server.fail("curl -L --fail-with-body --max-redirs 0 http://${movim.domain}/chat")
 
-        # Test basic Websocket
-        server.succeed("echo \"\" | ${lib.getExe pkgs.websocat} 'ws://${movim.domain}/ws/?path=login&offset=0' --origin 'http://${movim.domain}'")
+      # Test basic Websocket
+      server.succeed("echo | websocat --origin 'http://${movim.domain}' 'ws://${movim.domain}/ws/?path=login&offset=0'")
 
-        # Test login + create cookiejar
-        login_html = server.succeed("curl --fail-with-body -c /tmp/cookies http://${movim.domain}/login")
-        assert "${movim.description}" in login_html
-        assert "${movim.info}" in login_html
+      # Test login + create cookiejar
+      login_html = server.succeed("curl --fail-with-body -c /tmp/cookies http://${movim.domain}/login")
+      assert "${movim.description}" in login_html
+      assert "${movim.info}" in login_html
 
-        # Test authentication POST
-        server.succeed("curl --fail-with-body -b /tmp/cookies -X POST --data-urlencode 'username=${prosody.admin.JID}' --data-urlencode 'password=${prosody.admin.password}' http://${movim.domain}/login")
+      # Test authentication POST
+      server.succeed("curl --fail-with-body -b /tmp/cookies -X POST --data-urlencode 'username=${prosody.admin.JID}' --data-urlencode 'password=${prosody.admin.password}' http://${movim.domain}/login")
 
-        server.succeed("curl -L --fail-with-body --max-redirs 1 -b /tmp/cookies http://${movim.domain}/chat")
-      '';
-  }
-)
+      server.succeed("curl -L --fail-with-body --max-redirs 1 -b /tmp/cookies http://${movim.domain}/chat")
+    '';
+}
