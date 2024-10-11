From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: add doc & test for listen to all interfaces
Date: Fri, 11 Oct 2024 00:40:02 +0000
Message-ID: <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
In-Reply-To: <347823@nixpkgs.nixlore.dev>
References: <347823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347823/commits/87ce79b04348cce56709281c7b6424e907b15d61
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- adds a hint to the description of `services.immich.host`
  explaining how to enable listening to all interfaces
- in code, add hint that setting IMMICH_HOST="" does trigger Immich to
  listen on both IPv4 & IPv6 is an undocumented feature
  (at least no documentation of that parameter could be found)
- extend NixOS test to check for the undocumented env var to work
---
 nixos/modules/services/web-apps/immich.nix | 10 +++++++++-
 nixos/tests/web-apps/immich.nix            |  4 ++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index a45a4d5492cc..328788c6acd1 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -137,7 +137,15 @@ in
     host = mkOption {
       type = types.str;
       default = "localhost";
-      description = "The host that immich will listen on.";
+      example = ""; # all interfaces
+      # hint: the use of "" for IMMICH_HOST is not documented
+      # see https://docs.immich.app/install/environment-variables/#ports
+      # or https://github.com/immich-app/immich/blob/767caf9bfec2ec74ebdef6f58643ee9505da8550/docs/docs/install/environment-variables.md?plain=1#L70
+      # impl: https://github.com/immich-app/immich/blob/60f4dedb2991c8356d2977f1dc9cfa2cf666788c/server/src/app.common.ts#L90
+      description = ''
+        The host that immich will listen on.
+        Set to an empty string (`""`) to listen on all interfaces.
+      '';
     };
     port = mkOption {
       type = types.port;
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index 406b51600c4e..acf27c35371b 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -17,6 +17,7 @@
       services.immich = {
         enable = true;
         environment.IMMICH_LOG_LEVEL = "verbose";
+        host = ""; # all interfaces (example from module option)
         settings = {
           backup.database = {
             enabled = true;
@@ -46,6 +47,9 @@
     machine.wait_for_open_port(3003) # Machine learning
     machine.succeed("curl --fail http://localhost:2283/")
 
+    with subtest("verify listening to any IP (i.e. v4 & v6)"):
+      machine.succeed("ss -tln | grep -F '*:2283'")
+
     machine.succeed("""
       curl -f --json '{ "email": "test@example.com", "name": "Admin", "password": "admin" }' http://localhost:2283/api/auth/admin-sign-up
     """)
