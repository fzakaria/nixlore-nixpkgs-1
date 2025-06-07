From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] nixosTests.dnscrypt-proxy2: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:10 +0000
Message-ID: <414711.patch.9880867c4531@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/9880867c45313f14bdd817c9e00ae666c17b27d9
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  2 +-
 nixos/tests/dnscrypt-proxy2.nix | 70 ++++++++++++++++-----------------
 2 files changed, 34 insertions(+), 38 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6809992f579d..3dd822f01045 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -408,7 +408,7 @@ in
   dhparams = runTest ./dhparams.nix;
   disable-installer-tools = runTest ./disable-installer-tools.nix;
   discourse = runTest ./discourse.nix;
-  dnscrypt-proxy2 = handleTestOn [ "x86_64-linux" ] ./dnscrypt-proxy2.nix { };
+  dnscrypt-proxy2 = runTestOn [ "x86_64-linux" ] ./dnscrypt-proxy2.nix;
   dnsdist = import ./dnsdist.nix { inherit pkgs runTest; };
   doas = runTest ./doas.nix;
   docker = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./docker.nix;
diff --git a/nixos/tests/dnscrypt-proxy2.nix b/nixos/tests/dnscrypt-proxy2.nix
index eca17dfc7839..125cd463b0fe 100644
--- a/nixos/tests/dnscrypt-proxy2.nix
+++ b/nixos/tests/dnscrypt-proxy2.nix
@@ -1,42 +1,38 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  let
-    localProxyPort = 43;
-  in
-  {
-    name = "dnscrypt-proxy2";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ joachifm ];
-    };
+{ lib, ... }:
+let
+  localProxyPort = 43;
+in
+{
+  name = "dnscrypt-proxy2";
+  meta.maintainers = with lib.maintainers; [ joachifm ];
 
-    nodes = {
-      # A client running the recommended setup: DNSCrypt proxy as a forwarder
-      # for a caching DNS client.
-      client =
-        { ... }:
-        {
-          security.apparmor.enable = true;
+  nodes = {
+    # A client running the recommended setup: DNSCrypt proxy as a forwarder
+    # for a caching DNS client.
+    client =
+      { ... }:
+      {
+        security.apparmor.enable = true;
 
-          services.dnscrypt-proxy2.enable = true;
-          services.dnscrypt-proxy2.settings = {
-            listen_addresses = [ "127.0.0.1:${toString localProxyPort}" ];
-            sources.public-resolvers = {
-              urls = [ "https://download.dnscrypt.info/resolvers-list/v2/public-resolvers.md" ];
-              cache_file = "public-resolvers.md";
-              minisign_key = "RWQf6LRCGA9i53mlYecO4IzT51TGPpvWucNSCh1CBM0QTaLn73Y7GFO3";
-              refresh_delay = 72;
-            };
+        services.dnscrypt-proxy2.enable = true;
+        services.dnscrypt-proxy2.settings = {
+          listen_addresses = [ "127.0.0.1:${toString localProxyPort}" ];
+          sources.public-resolvers = {
+            urls = [ "https://download.dnscrypt.info/resolvers-list/v2/public-resolvers.md" ];
+            cache_file = "public-resolvers.md";
+            minisign_key = "RWQf6LRCGA9i53mlYecO4IzT51TGPpvWucNSCh1CBM0QTaLn73Y7GFO3";
+            refresh_delay = 72;
           };
-
-          services.dnsmasq.enable = true;
-          services.dnsmasq.settings.server = [ "127.0.0.1#${toString localProxyPort}" ];
         };
-    };
 
-    testScript = ''
-      client.wait_for_unit("dnsmasq")
-      client.wait_for_unit("dnscrypt-proxy2")
-      client.wait_until_succeeds("ss --numeric --udp --listening | grep -q ${toString localProxyPort}")
-    '';
-  }
-)
+        services.dnsmasq.enable = true;
+        services.dnsmasq.settings.server = [ "127.0.0.1#${toString localProxyPort}" ];
+      };
+  };
+
+  testScript = ''
+    client.wait_for_unit("dnsmasq")
+    client.wait_for_unit("dnscrypt-proxy2")
+    client.wait_until_succeeds("ss --numeric --udp --listening | grep -q ${toString localProxyPort}")
+  '';
+}
