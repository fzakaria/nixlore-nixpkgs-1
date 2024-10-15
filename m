From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/49] sshd: Disallow system calls for CPU emulation functionality
Date: Tue, 15 Oct 2024 06:52:23 +0000
Message-ID: <348701.patch.6a0b6593c77b@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/6a0b6593c77bb92450bd455d1afca07118f3e063
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See `man 5 systemd.exec` for details.

As recommended by `systemd-analyze security sshd`.
---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 195e2e6749a9..89e43f0e856e 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -864,6 +864,7 @@ in
               KillMode = "process";
               SystemCallFilter = [
                 "~@clock"
+                "~@cpu-emulation"
               ];
             }
             // (
