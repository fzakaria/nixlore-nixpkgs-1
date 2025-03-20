From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: allow users to override FQDN
Date: Thu, 20 Mar 2025 09:32:57 +0000
Message-ID: <391522.patch.4d537721f777@nixpkgs.nixlore.dev>
In-Reply-To: <391522@nixpkgs.nixlore.dev>
References: <391522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391522/commits/4d537721f77792e158c3fa4fa7a31d751a81fae6
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be useful for users where `${cfg.hostname}.${cfg.domain}` isn't
actually the fully quantified domain name of the server.
---
 nixos/modules/tasks/network-interfaces.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 68e5dc88d4be..fed91d189fa9 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -578,21 +578,22 @@ in
     };
 
     networking.fqdn = mkOption {
-      readOnly = true;
       type = types.str;
       default =
         if (cfg.hostName != "" && cfg.domain != null) then
           "${cfg.hostName}.${cfg.domain}"
         else
           throw ''
-            The FQDN is required but cannot be determined. Please make sure that
-            both networking.hostName and networking.domain are set properly.
+            The FQDN is required but cannot be determined from `networking.hostName`
+            and `networking.domain`. Please ensure these options are set properly or
+            set `networking.fqdn` directly.
           '';
       defaultText = literalExpression ''"''${networking.hostName}.''${networking.domain}"'';
       description = ''
-        The fully qualified domain name (FQDN) of this host. It is the result
-        of combining `networking.hostName` and `networking.domain.` Using this
-        option will result in an evaluation error if the hostname is empty or
+        The fully qualified domain name (FQDN) of this host. By default, it is
+        the result of combining `networking.hostName` and `networking.domain.`
+
+        Using this option will result in an evaluation error if the hostname is empty or
         no domain is specified.
 
         Modules that accept a mere `networking.hostName` but prefer a fully qualified
