From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/49] sshd: Disallow inheriting parent thread file capabilities
Date: Tue, 15 Oct 2024 06:52:52 +0000
Message-ID: <348701.patch.5bc12828e19b@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/5bc12828e19bfa61fff51ae44d68ff3ad271028d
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
index f2314ed2db59..90b5ef892d2a 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -877,6 +877,7 @@ in
                 "~CAP_NET_BROADCAST"
                 "~CAP_NET_RAW"
                 "~CAP_SETFCAP"
+                "~CAP_SETPCAP"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
