From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/49] sshd: Disallow using RAW and PACKET sockets
Date: Tue, 15 Oct 2024 06:52:50 +0000
Message-ID: <348701.patch.53c28d050410@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/53c28d050410a9b2e5f13055d8f66bdaecfc7410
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
index 88ee6e7fba7a..c1227ae69840 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -874,6 +874,7 @@ in
                 "~CAP_MAC_OVERRIDE"
                 "~CAP_MKNOD"
                 "~CAP_NET_BROADCAST"
+                "~CAP_NET_RAW"
                 "~CAP_SETFCAP"
               ];
               ExecStart =
