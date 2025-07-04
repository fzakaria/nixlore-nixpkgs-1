From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/rspamd: fix option documentation
Date: Fri, 04 Jul 2025 03:54:53 +0000
Message-ID: <422272.patch.1a61a83ff254@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272/commits/1a61a83ff2540fb52697d0ce9b3a953f315e918a
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/rspamd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index 715376e24f88..fb750507d902 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -33,11 +33,13 @@ let
         owner = mkOption {
           type = types.str;
           default = "${cfg.user}";
+          defaultText = literalExpression "config.services.rspamd.user";
           description = "Owner to set on unix socket";
         };
         group = mkOption {
           type = types.str;
           default = "${cfg.group}";
+          defaultText = literalExpression "config.services.rspamd.group";
           description = "Group to set on unix socket";
         };
         rawEntry = mkOption {
