From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] squid: add inverse test
Date: Tue, 25 Feb 2025 10:14:16 +0000
Message-ID: <384972.patch.019f100d178c@nixpkgs.nixlore.dev>
In-Reply-To: <384972@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972/commits/019f100d178c483c86b86000f4a13d16136c4856
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md        |  7 +++++
 nixos/modules/services/networking/squid.nix |  2 +-
 nixos/tests/squid.nix                       | 35 +++++++++++++++++----
 3 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index deaea2f3c7fa..c4016edcf3c4 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -4,6 +4,13 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `services.rippled` has been removed, as `rippled` was broken and had not been updated since 2022.
+
+- `services.rippleDataApi` has been removed, as `ripple-data-api` was broken and had not been updated since 2022.
+
+- `squid` has been updated to version 7, this release includes multiple breaking changes, like ESI removal.
+  For more information, [check the release notes](https://github.com/squid-cache/squid/releases/tag/SQUID_7_0_1).
+
 - The [`no-broken-symlinks` hook](https://nixos.org/manual/nixpkgs/unstable/#no-broken-symlinks.sh) was added to catch builds containing dangling or reflexive symlinks, as these are indicative of problems with packaging.
   The hook can be disabled by providing `dontCheckForBrokenSymlinks = true;` as an argument to `mkDerivation`.
   For more information, [check the docs](https://nixos.org/manual/nixpkgs/unstable/#no-broken-symlinks.sh) or [see this PR](https://github.com/NixOS/nixpkgs/pull/370750).
diff --git a/nixos/modules/services/networking/squid.nix b/nixos/modules/services/networking/squid.nix
index 7bcbc0ec151f..e30808a7d00c 100644
--- a/nixos/modules/services/networking/squid.nix
+++ b/nixos/modules/services/networking/squid.nix
@@ -67,7 +67,7 @@ let
     http_access deny to_localhost
 
     # Application logs to syslog, access and store logs have specific files
-    cache_log       syslog
+    cache_log       stdio:/var/log/squid/cache.log
     access_log      stdio:/var/log/squid/access.log
     cache_store_log stdio:/var/log/squid/store.log
 
diff --git a/nixos/tests/squid.nix b/nixos/tests/squid.nix
index 7b38e5c75b10..6518158b0e49 100644
--- a/nixos/tests/squid.nix
+++ b/nixos/tests/squid.nix
@@ -56,6 +56,24 @@ import ./make-test-python.nix (
           {
             virtualisation.vlans = [ 1 ];
             networking.firewall.enable = true;
+
+            # NOTE: the client doesn't need a HTTP server, this is here to allow a validation of the proxy acl
+            networking.firewall.allowedTCPPorts = [ 80 ];
+
+            services.nginx = {
+              enable = true;
+
+              virtualHosts."server" = {
+                root = "/etc";
+                locations."/".index = "hostname";
+                listen = [
+                  {
+                    addr = "0.0.0.0";
+                    port = 80;
+                  }
+                ];
+              };
+            };
           }
         ];
 
@@ -68,6 +86,8 @@ import ./make-test-python.nix (
         lib.mkMerge [
           commonConfig
           {
+            nixpkgs.config.permittedInsecurePackages = [ "squid-7.0.1" ];
+
             virtualisation.vlans = [
               1
               2
@@ -75,10 +95,6 @@ import ./make-test-python.nix (
             networking.firewall.enable = true;
             networking.firewall.allowedTCPPorts = [ config.services.squid.proxyPort ];
 
-            nixpkgs.config.permittedInsecurePackages = [
-              "squid-6.12"
-            ];
-
             services.squid = {
               enable = true;
 
@@ -86,6 +102,7 @@ import ./make-test-python.nix (
                 acl client src ${clientIp}
                 acl server dst ${serverIp}
                 http_access allow client server
+                http_access deny all
               '';
             };
           }
@@ -157,9 +174,15 @@ import ./make-test-python.nix (
 
         with subtest("HTTP"):
             # the client cannot reach the server directly over HTTP
-            client.fail('[[ `timeout 3 curl http://${serverIp}` ]]')
+            client.fail('[[ `timeout 3 curl --fail-with-body http://${serverIp}` ]]')
             # ... but can with the proxy
-            client.succeed('[[ `timeout 3 curl --proxy http://${proxyInternalIp}:3128 http://${serverIp}` == "server" ]]')
+            client.succeed('[[ `timeout 3 curl --fail-with-body --proxy http://${proxyInternalIp}:3128 http://${serverIp}` == "server" ]]')
+            # and cannot from the server (with a 4xx error code) and ...
+            server.fail('[[ `timeout 3 curl --fail-with-body --proxy http://${proxyExternalIp}:3128 http://${clientIp}` == "client" ]]')
+            # .. not the client hostname
+            server.fail('[[ `timeout 3 curl --proxy http://${proxyExternalIp}:3128 http://${clientIp}` == "client" ]]')
+            # with an explicit deny message (no --fail because we want to parse the returned message)
+            server.succeed('[[ `timeout 3 curl --proxy http://${proxyExternalIp}:3128 http://${clientIp}` == *"ERR_ACCESS_DENIED"* ]]')
       '';
   }
 )
