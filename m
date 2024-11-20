From: "Juanjo Presa" <juanjo.presa@nadanix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix fqdnOrHostname for empty hostname
Date: Wed, 20 Nov 2024 20:08:26 +0000
Message-ID: <357647.patch.973132522556@nixpkgs.nixlore.dev>
In-Reply-To: <357647@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647/commits/973132522556b1a2ea97cb3e799274da2d4c3cf6
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index c9ea31a85bee..55ecffa503be 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -506,17 +506,17 @@ in
     networking.fqdnOrHostName = mkOption {
       readOnly = true;
       type = types.str;
-      default = if cfg.domain == null then cfg.hostName else cfg.fqdn;
-      defaultText = literalExpression ''
-        if cfg.domain == null then cfg.hostName else cfg.fqdn
-      '';
+      default =  if (cfg.hostName == "" || cfg.domain == null)
+        then cfg.hostName
+        else cfg.fqdn;
+      defaultText = literalExpression ''if (cfg.hostName == "" || cfg.domain == null) then cfg.hostName else cfg.fqdn;'';
       description = ''
         Either the fully qualified domain name (FQDN), or just the host name if
         it does not exists.
 
         This is a convenience option for modules to read instead of `fqdn` when
         a mere `hostName` is also an acceptable value; this option does not
-        throw an error when `domain` is unset.
+        throw an error when `domain` or `hostName` is unset.
       '';
     };
 
