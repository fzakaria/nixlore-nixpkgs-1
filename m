From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/49] sshd: Disallow setting the FS_APPEND_FL and FS_IMMUTABLE_FL inode flags
Date: Tue, 15 Oct 2024 06:52:45 +0000
Message-ID: <348701.patch.971dc8d1d5cd@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/971dc8d1d5cde21e9a0182e8beb60941f1fe3d16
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
index bccc3549b9db..9bc8924a3471 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -869,6 +869,7 @@ in
                 "~CAP_IPC_OWNER"
                 "~CAP_KILL"
                 "~CAP_LEASE"
+                "~CAP_LINUX_IMMUTABLE"
                 "~CAP_SETFCAP"
               ];
               ExecStart =
