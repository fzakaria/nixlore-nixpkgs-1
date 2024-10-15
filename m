From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/49] sshd: Disallow system calls for loading and unloading of kernel modules
Date: Tue, 15 Oct 2024 06:52:25 +0000
Message-ID: <348701.patch.71801dd1cc2e@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/71801dd1cc2eb0f4ffbe8d48d0ec6a1c8e280e6c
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
index 7bc5524e13f1..61e09a4fe0be 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -866,6 +866,7 @@ in
                 "~@clock"
                 "~@cpu-emulation"
                 "~@debug"
+                "~@module"
               ];
             }
             // (
