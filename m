From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/49] sshd: Disallow system calls for enabling/disabling swap devices
Date: Tue, 15 Oct 2024 06:52:29 +0000
Message-ID: <348701.patch.2d20d97d2f7a@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/2d20d97d2f7a645768bde7bbc6b58ad806ff8185
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by `systemd-analyze security sshd`.

See `man 5 systemd.exec` for details.
---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 8dc502244268..21e02ebf0423 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -870,6 +870,7 @@ in
                 "~@obsolete"
                 "~@raw-io"
                 "~@reboot"
+                "~@swap"
               ];
             }
             // (
