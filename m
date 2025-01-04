From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/strongswan: add package option
Date: Sat, 04 Jan 2025 12:10:06 +0000
Message-ID: <370840.patch.25ecc0ed58ca@nixpkgs.nixlore.dev>
In-Reply-To: <370840@nixpkgs.nixlore.dev>
References: <370840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370840/commits/25ecc0ed58ca46f6d28afeacad0f7a20aacf3af0
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/strongswan.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index 5144a0c4e034..4433442d2ede 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -15,6 +15,7 @@ let
     mkIf
     mkEnableOption
     mkOption
+    mkPackageOption
     types
     literalExpression
     optionalString
@@ -81,6 +82,8 @@ in
   options.services.strongswan = {
     enable = mkEnableOption "strongSwan";
 
+    package = mkPackageOption pkgs "strongswan" { };
+
     secrets = mkOption {
       type = types.listOf types.str;
       default = [ ];
@@ -200,7 +203,7 @@ in
           };
         };
         serviceConfig = {
-          ExecStart = "${pkgs.strongswan}/sbin/ipsec start --nofork";
+          ExecStart = "${cfg.package}/sbin/ipsec start --nofork";
         };
         preStart = ''
           # with 'nopeerdns' setting, ppp writes into this folder
