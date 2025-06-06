From: "Tom Vincent" <github@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrbk: add ssh authorized_keys restrictions
Date: Fri, 06 Jun 2025 14:36:28 +0000
Message-ID: <414530.patch.8d8b8d23ad0f@nixpkgs.nixlore.dev>
In-Reply-To: <414530@nixpkgs.nixlore.dev>
References: <414530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414530/commits/8d8b8d23ad0ff81e4e1c541fbceb2b19b13623a3
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `restrict` option:

> Enable all restrictions, i.e. disable port, agent and X11 forwarding, as well as disabling PTY allocation and execution of ~/.ssh/rc. If any future restriction capabilities are added to authorized_keys files, they will be included in this set.

--- [sshd(8)](https://man.archlinux.org/man/sshd.8#restrict)

This is also given in the [ssh_filter_btrbk(1)](https://digint.ch/btrbk/doc/ssh_filter_btrbk.1.html) example and makes sense as a default.
---
 nixos/modules/services/backup/btrbk.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index 9e39bb8ed4bb..1c9dbbcffafa 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -336,7 +336,7 @@ in
         in
         ''command="${pkgs.util-linux}/bin/ionice -t -c ${toString ioniceClass} ${
           optionalString (cfg.niceness >= 1) "${pkgs.coreutils}/bin/nice -n ${toString cfg.niceness}"
-        } ${pkgs.btrbk}/share/btrbk/scripts/ssh_filter_btrbk.sh ${sudo_doas_flag} ${options}" ${v.key}''
+        } ${pkgs.btrbk}/share/btrbk/scripts/ssh_filter_btrbk.sh ${sudo_doas_flag} ${options}",restrict ${v.key}''
       ) cfg.sshAccess;
     };
     users.groups.btrbk = { };
