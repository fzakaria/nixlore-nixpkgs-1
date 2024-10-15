From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/49] sshd: Disallow vhangup(2) and various privileged ioctl(2) operations on VTs
Date: Tue, 15 Oct 2024 06:53:03 +0000
Message-ID: <348701.patch.9d3de018ebf3@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/9d3de018ebf3d84ca7dc58d908e68d17d6c6e52e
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
index a513d6faca60..cc67a150eed6 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -888,6 +888,7 @@ in
                 "~CAP_SYS_RAWIO"
                 "~CAP_SYS_RESOURCE"
                 "~CAP_SYS_TIME"
+                "~CAP_SYS_TTY_CONFIG"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
