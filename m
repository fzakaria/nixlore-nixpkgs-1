From: "fasheng" <fasheng@fasheng.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fail2ban: fix default value for banaction-allports
Date: Sat, 30 Dec 2023 20:58:50 +0000
Message-ID: <277790.patch.9aab29f79546@nixpkgs.nixlore.dev>
In-Reply-To: <277790@nixpkgs.nixlore.dev>
References: <277790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277790/commits/9aab29f7954603822f92578854264faa1ad2a703
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's iptables-allports instead of iptables-allport.

https://github.com/fail2ban/fail2ban/tree/master/config/action.d
(cherry picked from commit 148580e4d4f6dc3640ccccc9157d89b00ed3bb52)
---
 nixos/modules/services/security/fail2ban.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 235f29ab8a6a..3400df370e48 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -128,8 +128,8 @@ in
       };
 
       banaction-allports = mkOption {
-        default = if config.networking.nftables.enable then "nftables-allport" else "iptables-allport";
-        defaultText = literalExpression ''if config.networking.nftables.enable then "nftables-allport" else "iptables-allport"'';
+        default = if config.networking.nftables.enable then "nftables-allports" else "iptables-allports";
+        defaultText = literalExpression ''if config.networking.nftables.enable then "nftables-allports" else "iptables-allports"'';
         type = types.str;
         description = lib.mdDoc ''
           Default banning action (e.g. iptables, iptables-new, iptables-multiport,
