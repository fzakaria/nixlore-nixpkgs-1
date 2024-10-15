From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/49] sshd: Disallow establishing leases on arbitrary files
Date: Tue, 15 Oct 2024 06:52:44 +0000
Message-ID: <348701.patch.045d79ef7ee6@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/045d79ef7ee6fd5c302220c98383fad2912a01cf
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
index e7483d4c000d..bccc3549b9db 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -868,6 +868,7 @@ in
                 "~CAP_IPC_LOCK"
                 "~CAP_IPC_OWNER"
                 "~CAP_KILL"
+                "~CAP_LEASE"
                 "~CAP_SETFCAP"
               ];
               ExecStart =
