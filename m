From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] nixos/mautrix: restrict default appservice listeners to loopback
Date: Fri, 11 Dec 2026 22:12:52 +0000
Message-ID: <601053.patch.112540543ccd@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/112540543ccd37218df52d6c45250429571505f4
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../services/matrix/mautrix/common.nix        | 67 +++++++++----------
 .../services/matrix/mautrix/signal.nix        |  4 +-
 .../services/matrix/mautrix/whatsapp.nix      |  4 +-
 nixos/tests/matrix/mautrix.nix                |  2 +
 4 files changed, 36 insertions(+), 41 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index b1d2e9a73e3a..54bd5f20f790 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -76,44 +76,37 @@ let
     nixosConfig:
     if nixosConfig.services.matrix-synapse.enable then
       let
-        listeners =
-          (nixosConfig.services.matrix-synapse.settings.listeners or [ ])
-          ++ lib.concatMap (w: w.worker_listeners or [ ]) (
-            lib.attrValues (nixosConfig.services.matrix-synapse.workers or { })
-          );
-        clientListener = lib.findFirst (
-          l: (l.port or null) != null && lib.any (r: lib.elem "client" (r.names or [ ])) (l.resources or [ ])
-        ) null listeners;
-        scheme = if clientListener != null && (clientListener.tls or false) then "https" else "http";
-        port = if clientListener != null then clientListener.port else 8008;
-        bindAddresses =
-          if clientListener != null && (clientListener.bind_addresses or null) != null then
-            clientListener.bind_addresses
-          else
-            [ ];
-        host =
-          if lib.elem "127.0.0.1" bindAddresses || lib.elem "0.0.0.0" bindAddresses then
-            "127.0.0.1"
-          else if
-            lib.any (
-              a:
-              lib.elem a [
-                "::1"
-                "::"
-                "[::1]"
-                "[::]"
-              ]
-            ) bindAddresses
-          then
-            "[::1]"
-          else if bindAddresses != [ ] then
-            connectHost (lib.head bindAddresses)
-          else
-            "127.0.0.1";
+        synapse = nixosConfig.services.matrix-synapse;
+        # A worker may serve only some client routes. TLS endpoints need a
+        # certificate name and UNIX sockets generally sit behind a proxy.
+        localUrls = lib.unique (
+          lib.concatMap (
+            l:
+            if
+              l.type != "http"
+              || l.port == null
+              || l.bind_addresses == null
+              || l.tls == true
+              || !lib.any (r: lib.elem "client" r.names) l.resources
+            then
+              [ ]
+            else
+              let
+                hosts = map connectHost l.bind_addresses;
+                host = lib.findFirst (h: lib.elem h hosts) null [
+                  "127.0.0.1"
+                  "[::1]"
+                ];
+              in
+              lib.optional (host != null) "http://${host}:${toString l.port}"
+          ) synapse.settings.listeners
+        );
       in
       {
-        domain = lib.mkDefault nixosConfig.services.matrix-synapse.settings.server_name;
-        address = lib.mkDefault "${scheme}://${host}:${toString port}";
+        domain = lib.mkDefault synapse.settings.server_name;
+      }
+      // lib.optionalAttrs (synapse.workers == { } && lib.length localUrls == 1) {
+        address = lib.mkDefault (lib.head localUrls);
       }
     else
       lib.optionalAttrs nixosConfig.services.matrix-conduit.enable {
@@ -368,7 +361,7 @@ let
           assertion =
             bridgeCfg.settings.homeserver.domain or "" != ""
             && bridgeCfg.settings.homeserver.address or "" != "";
-          message = "${optionPath}.settings.homeserver.{address,domain} must be set.";
+          message = "${optionPath}.settings.homeserver.{address,domain} must be set. For Synapse with workers, TLS, a UNIX socket or multiple local client endpoints, set address to the client API URL.";
         }
         {
           assertion = bridgeCfg.settings.bridge.permissions or { } != { };
diff --git a/nixos/modules/services/matrix/mautrix/signal.nix b/nixos/modules/services/matrix/mautrix/signal.nix
index 6dd40d011376..55afbfb87cde 100644
--- a/nixos/modules/services/matrix/mautrix/signal.nix
+++ b/nixos/modules/services/matrix/mautrix/signal.nix
@@ -19,7 +19,6 @@ common.mkBridge {
       permissions."*" = "relay";
     };
     appservice = {
-      hostname = "[::]";
       port = 29328;
       id = "signal";
       bot = {
@@ -70,12 +69,13 @@ common.mkBridge {
   '';
   settingsDefaultText = lib.literalMD ''
     Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
-    `[::]:29328` (`http://127.0.0.1:<port>`), stdout logging, and
+    `127.0.0.1:29328`, stdout logging, and
     `bridge.permissions."*" = "relay"`.
   '';
   meta = {
     doc = ./signal.md;
     maintainers = with lib.maintainers; [
+      eymeric
       pentane
       frederictobiasc
     ];
diff --git a/nixos/modules/services/matrix/mautrix/whatsapp.nix b/nixos/modules/services/matrix/mautrix/whatsapp.nix
index 03cd82153b1a..3c63cdbb6aaa 100644
--- a/nixos/modules/services/matrix/mautrix/whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix/whatsapp.nix
@@ -23,7 +23,6 @@ common.mkBridge {
       permissions."*" = "relay";
     };
     appservice = {
-      hostname = "[::]";
       port = 29318;
       id = "whatsapp";
       bot = {
@@ -74,12 +73,13 @@ common.mkBridge {
   '';
   settingsDefaultText = lib.literalMD ''
     Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
-    `[::]:29318` (`http://127.0.0.1:<port>`), stdout logging, and
+    `127.0.0.1:29318`, stdout logging, and
     `bridge.permissions."*" = "relay"`.
   '';
   meta = {
     doc = ./whatsapp.md;
     maintainers = with lib.maintainers; [
+      eymeric
       pentane
       frederictobiasc
     ];
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index bfab60ef2b42..5ff154232693 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -128,6 +128,8 @@ in
           machine.wait_for_unit("${unit}-registration.service")
           machine.wait_for_unit("${unit}.service")
           machine.wait_for_open_port(${appservicePort})
+          listeners = machine.succeed("ss -H -ltn 'sport = :${appservicePort}'").splitlines()
+          assert [line.split()[3] for line in listeners] == ["127.0.0.1:${appservicePort}"]
           as_token = config_value(".appservice.as_token")
           hs_token = config_value(".appservice.hs_token")
           assert as_token and hs_token
