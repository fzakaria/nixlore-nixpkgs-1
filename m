From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nitter: rename guestAccounts to sessionsFile
Date: Tue, 25 Mar 2025 09:49:14 +0000
Message-ID: <393028.patch.b6ba4a499c5e@nixpkgs.nixlore.dev>
In-Reply-To: <393028@nixpkgs.nixlore.dev>
References: <393028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393028/commits/b6ba4a499c5ecdbacefbbfb265427e059ed15323
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for consistency with upstream, see
https://github.com/zedeus/nitter/commit/6fcd849eff51ad1ee6e6078e3236896ab97803b6
---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 nixos/modules/services/misc/nitter.nix        | 20 +++++++++++--------
 nixos/tests/nitter.nix                        |  4 ++--
 3 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 269b308fc3f8..40d417a3b07b 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -462,6 +462,8 @@
 
 - `nodePackages.ganache` has been removed, as the package has been deprecated by upstream.
 
+- `services.nitter.guestAccounts` has been renamed to `services.nitter.sessionsFile`, for consistency with upstream. The file format is unchanged.
+
 - `virtualisation.azure.agent` option provided by `azure-agent.nix` is replaced by `services.waagent`, and will be removed in a future release.
 
 - `matomo` now defaults to version 5 (previously available as `matomo_5`). Version 4 has been removed as it reached EOL on December 19, 2024.
diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
index 39aa069936f1..48ccc617b010 100644
--- a/nixos/modules/services/misc/nitter.nix
+++ b/nixos/modules/services/misc/nitter.nix
@@ -64,6 +64,10 @@ in
       "nitter"
       "replaceInstagram"
     ] "Nitter no longer supports this option as Bibliogram has been discontinued.")
+    (lib.mkRenamedOptionModule
+      [ "services" "nitter" "guestAccounts" ]
+      [ "services" "nitter" "sessionsFile" ]
+    )
   ];
 
   options = {
@@ -322,20 +326,20 @@ in
         '';
       };
 
-      guestAccounts = lib.mkOption {
+      sessionsFile = lib.mkOption {
         type = lib.types.path;
-        default = "/var/lib/nitter/guest_accounts.jsonl";
+        default = "/var/lib/nitter/sessions.jsonl";
         description = ''
-          Path to the guest accounts file.
+          Path to the session tokens file.
 
-          This file contains a list of guest accounts that can be used to
+          This file contains a list of session tokens that can be used to
           access the instance without logging in. The file is in JSONL format,
           where each line is a JSON object with the following fields:
 
           {"oauth_token":"some_token","oauth_token_secret":"some_secret_key"}
 
-          See <https://github.com/zedeus/nitter/wiki/Guest-Account-Branch-Deployment>
-          for more information on guest accounts and how to generate them.
+          See <https://github.com/zedeus/nitter/wiki/Creating-session-tokens>
+          for more information on session tokens and how to generate them.
         '';
       };
 
@@ -369,11 +373,11 @@ in
       after = [ "network-online.target" ];
       serviceConfig = {
         DynamicUser = true;
-        LoadCredential = "guestAccountsFile:${cfg.guestAccounts}";
+        LoadCredential = "sessionsFile:${cfg.sessionsFile}";
         StateDirectory = "nitter";
         Environment = [
           "NITTER_CONF_FILE=/var/lib/nitter/nitter.conf"
-          "NITTER_ACCOUNTS_FILE=%d/guestAccountsFile"
+          "NITTER_SESSIONS_FILE=%d/sessionsFile"
         ];
         # Some parts of Nitter expect `public` folder in working directory,
         # see https://github.com/zedeus/nitter/issues/414
diff --git a/nixos/tests/nitter.nix b/nixos/tests/nitter.nix
index 22466ec53a09..3b063c9f19ae 100644
--- a/nixos/tests/nitter.nix
+++ b/nixos/tests/nitter.nix
@@ -8,7 +8,7 @@ import ./make-test-python.nix (
     # These credentials are from the nitter wiki and are expired. We must provide
     # credentials in the correct format, otherwise nitter fails to start. They
     # must not be valid, as unauthorized errors are handled gracefully.
-    guestAccountFile = pkgs.writeText "guest_accounts.jsonl" ''
+    sessionsFile = pkgs.writeText "sessions.jsonl" ''
       {"oauth_token":"1719213587296620928-BsXY2RIJEw7fjxoNwbBemgjJhueK0m","oauth_token_secret":"N0WB0xhL4ng6WTN44aZO82SUJjz7ssI3hHez2CUhTiYqy"}
     '';
   in
@@ -22,7 +22,7 @@ import ./make-test-python.nix (
         # Test CAP_NET_BIND_SERVICE
         server.port = 80;
         # Provide dummy guest accounts
-        guestAccounts = guestAccountFile;
+        inherit sessionsFile;
       };
     };
 
