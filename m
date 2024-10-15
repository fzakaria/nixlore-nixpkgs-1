From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/49] sshd: Disallow locking memory and allocating memory using huge pages
Date: Tue, 15 Oct 2024 06:52:42 +0000
Message-ID: <348701.patch.d6e48e5d0b8e@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/d6e48e5d0b8ebe9b34a96c259d28253ca87db0d5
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
index 6e006938d125..9ae4ed7f4608 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -865,6 +865,7 @@ in
                 "~CAP_DAC_READ_SEARCH"
                 "~CAP_FOWNER"
                 "~CAP_FSETID"
+                "~CAP_IPC_LOCK"
                 "~CAP_IPC_OWNER"
                 "~CAP_SETFCAP"
               ];
