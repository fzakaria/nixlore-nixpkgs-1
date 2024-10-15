From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/49] sshd: Disallow overriding Mandatory Access Control
Date: Tue, 15 Oct 2024 06:52:47 +0000
Message-ID: <348701.patch.307c9768d6c8@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/307c9768d6c8a7b41515b9e97060049087557c1b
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
index 196fc5dea5e7..53011fc00b08 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -871,6 +871,7 @@ in
                 "~CAP_LEASE"
                 "~CAP_LINUX_IMMUTABLE"
                 "~CAP_MAC_ADMIN"
+                "~CAP_MAC_OVERRIDE"
                 "~CAP_SETFCAP"
               ];
               ExecStart =
