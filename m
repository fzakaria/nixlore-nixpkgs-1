From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/49] sshd: Disallow various network-related operations
Date: Tue, 15 Oct 2024 06:52:51 +0000
Message-ID: <348701.patch.08a190d51646@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/08a190d51646021124b07e7fcbd2899e88d61ee4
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
index c1227ae69840..f2314ed2db59 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -873,6 +873,7 @@ in
                 "~CAP_MAC_ADMIN"
                 "~CAP_MAC_OVERRIDE"
                 "~CAP_MKNOD"
+                "~CAP_NET_ADMIN"
                 "~CAP_NET_BROADCAST"
                 "~CAP_NET_RAW"
                 "~CAP_SETFCAP"
