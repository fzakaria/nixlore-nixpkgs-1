From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/49] sshd: Disallow making socket broadcasts, and listening to multicasts
Date: Tue, 15 Oct 2024 06:52:49 +0000
Message-ID: <348701.patch.529cb83f3891@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/529cb83f38910016e772b368f8b00e473b7bce02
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
index dc2cac04f2c1..88ee6e7fba7a 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -873,6 +873,7 @@ in
                 "~CAP_MAC_ADMIN"
                 "~CAP_MAC_OVERRIDE"
                 "~CAP_MKNOD"
+                "~CAP_NET_BROADCAST"
                 "~CAP_SETFCAP"
               ];
               ExecStart =
