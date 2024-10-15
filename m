From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/49] sshd: Enforce permission checks for operations on System V IPC objects
Date: Tue, 15 Oct 2024 06:52:36 +0000
Message-ID: <348701.patch.cf76f261a8fa@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/cf76f261a8fa4d58ffb7e82886fc87185f5a3ab4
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
index 5574d59a579c..e9080ac8ca2b 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -860,6 +860,7 @@ in
                 "~CAP_DAC_READ_SEARCH"
                 "~CAP_FOWNER"
                 "~CAP_FSETID"
+                "~CAP_IPC_OWNER"
                 "~CAP_SETFCAP"
               ];
               ExecStart =
