From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Mon, 08 Jan 2024 17:42:42 +0000
Message-ID: <277626.c1881548047@nixpkgs.nixlore.dev>
In-Reply-To: <277626@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#issuecomment-1881548047
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on the previous PR's merge commit, so GitHub shows the appropriate commit set and diff.  Only change in file is from #276499 being merged :
```diff
❯ git --no-pager diff c8f25bf f5ed08f -- nixos/modules/security/pam.nix
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index aedcac44cf71..95aceeaccc5c 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1473,6 +1473,13 @@ in
           `security.pam.zfs.enable` requires enabling ZFS (`boot.zfs.enabled` or `boot.zfs.enableUnstable`).
         '';
       }
+      {
+        assertion = config.security.pam.enableSSHAgentAuth -> config.services.openssh.authorizedKeysFiles != [];
+        message = ''
+          `security.pam.enableSSHAgentAuth` requires `services.openssh.authorizedKeysFiles` to be a non-empty list.
+          Did you forget to set `services.openssh.enable` ?
+        '';
+      }
     ];

     warnings = optional
```
