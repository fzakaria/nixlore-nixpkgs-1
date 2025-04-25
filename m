From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/anubis: add missing botPolicy option implementation
Date: Fri, 25 Apr 2025 03:19:48 +0000
Message-ID: <401622.patch.8af12908c217@nixpkgs.nixlore.dev>
In-Reply-To: <401622@nixpkgs.nixlore.dev>
References: <401622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401622/commits/8af12908c217bba4b30bea5690e8dba9938739ac
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/anubis.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index d44619446b7c..968595d303d1 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -55,7 +55,7 @@ let
           type = types.str;
         };
 
-        botPolicy = lib.mkOption {
+        botPolicy = mkDefaultOption "botPolicy" {
           default = null;
           description = ''
             Anubis policy configuration in Nix syntax. Set to `null` to use the baked-in policy which should be
@@ -265,7 +265,18 @@ in
         wants = [ "network-online.target" ];
 
         environment = lib.mapAttrs (lib.const (lib.generators.mkValueStringDefault { })) (
-          lib.filterAttrs (_: v: v != null) instance.settings
+          lib.filterAttrs (_: v: v != null) (
+            instance.settings
+            // {
+              POLICY_FNAME =
+                if instance.settings.POLICY_FNAME != null then
+                  instance.settings.POLICY_FNAME
+                else if instance.botPolicy != null then
+                  jsonFormat.generate "${instanceName name}-botPolicy.json" instance.botPolicy
+                else
+                  null;
+            }
+          )
         );
 
         serviceConfig = {
