From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soju: default services.soju.hostName to FQDN
Date: Sun, 03 Dec 2023 12:34:17 +0000
Message-ID: <271856.patch.ca5529cd3f3e@nixpkgs.nixlore.dev>
In-Reply-To: <271856@nixpkgs.nixlore.dev>
References: <271856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271856/commits/ca5529cd3f3eeb189149448893689235d36dcc22
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

soju wants the configured hostname to be a fully-qualified domain
name:

	warning: hostname %q is not a fully qualified domain name

The NixOS networking.hostName option is not supposed to have any dots
in it — those go in networking.domain.  So we need to construct the
FQDN if we can and pass it to soju.
---
 nixos/modules/services/networking/soju.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index 7f0ac3e3b8e6..dc7fe16207c1 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -41,8 +41,13 @@ in
 
     hostName = mkOption {
       type = types.str;
-      default = config.networking.hostName;
-      defaultText = literalExpression "config.networking.hostName";
+      default =
+        config.networking.hostName +
+        optionalString (config.networking.domain != null) ".${config.networking.domain}";
+      defaultText = literalExpression ''
+        config.networking.hostName +
+        optionalString (config.networking.domain != null) ".''${config.networking.domain}"
+      '';
       description = lib.mdDoc "Server hostname.";
     };
 
