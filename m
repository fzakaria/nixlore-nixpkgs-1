From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/49] sshd: Disallow bypassing permission checks for sending signals
Date: Tue, 15 Oct 2024 06:52:43 +0000
Message-ID: <348701.patch.1e79d2686b96@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/1e79d2686b968b6bbd00268c98ce3bbb913ecabf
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
index 9ae4ed7f4608..e7483d4c000d 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -867,6 +867,7 @@ in
                 "~CAP_FSETID"
                 "~CAP_IPC_LOCK"
                 "~CAP_IPC_OWNER"
+                "~CAP_KILL"
                 "~CAP_SETFCAP"
               ];
               ExecStart =
