From: "Sammy Etur" <sammyetur11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kanidm: fix unixd config v2 support
Date: Tue, 18 Mar 2025 21:12:49 +0000
Message-ID: <391085.patch.0923c8012183@nixpkgs.nixlore.dev>
In-Reply-To: <391085@nixpkgs.nixlore.dev>
References: <391085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391085/commits/0923c8012183103b6fd22bdb63602f993c2c5342
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/391080
---
 nixos/modules/services/security/kanidm.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 5853940e6758..687c568cd4a5 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -368,11 +368,6 @@ in
         freeformType = settingsFormat.type;
 
         options = {
-          pam_allowed_login_groups = mkOption {
-            description = "Kanidm groups that are allowed to login using PAM.";
-            example = "my_pam_group";
-            type = types.listOf types.str;
-          };
           hsm_pin_path = mkOption {
             description = "Path to a HSM pin.";
             default = "/var/cache/kanidm-unixd/hsm-pin";
@@ -382,8 +377,9 @@ in
       };
       description = ''
         Configure Kanidm unix daemon.
-        See [the documentation](https://kanidm.github.io/kanidm/stable/integrations/pam_and_nsswitch.html#the-unix-daemon)
-        and [example configuration](https://github.com/kanidm/kanidm/blob/master/examples/unixd)
+        See [the documentation](https://kanidm.github.io/kanidm/stable/integrations/pam_and_nsswitch.html#the-unix-daemon),
+        [example configuration](https://github.com/kanidm/kanidm/blob/master/examples/unixd)
+        and the [source](https://github.com/kanidm/kanidm/blob/master/unix_integration/resolver/src/unix_config.rs)
         for possible values.
       '';
     };
