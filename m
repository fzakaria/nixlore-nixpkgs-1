From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/49] sshd: Disallow various admin operations
Date: Tue, 15 Oct 2024 06:52:54 +0000
Message-ID: <348701.patch.5d6bff9e56d1@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/5d6bff9e56d13b253a5056fb2323725ffbfadd28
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
index 5ba7e7bebaca..647ddb15c7ee 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -879,6 +879,7 @@ in
                 "~CAP_SETFCAP"
                 "~CAP_SETPCAP"
                 "~CAP_SYSLOG"
+                "~CAP_SYS_ADMIN"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
