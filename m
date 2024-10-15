From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/49] sshd: Disallow using reboot(2) and kexec_load(2)
Date: Tue, 15 Oct 2024 06:52:55 +0000
Message-ID: <348701.patch.96b848a16d72@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/96b848a16d72f47cb3f85698f7cf031d809f5cc9
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by `systemd-analyze security sshd`.

See `man 7 capabilities` for details.
---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 647ddb15c7ee..39f0733f69d6 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -880,6 +880,7 @@ in
                 "~CAP_SETPCAP"
                 "~CAP_SYSLOG"
                 "~CAP_SYS_ADMIN"
+                "~CAP_SYS_BOOT"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
