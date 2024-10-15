From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/49] sshd: Disallow I/O port operations and more
Date: Tue, 15 Oct 2024 06:53:00 +0000
Message-ID: <348701.patch.f069ecd3f980@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/f069ecd3f980b120269b4267a36f3b8b8f980a32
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
index 314127c926b5..fbe81f546018 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -885,6 +885,7 @@ in
                 "~CAP_SYS_NICE"
                 "~CAP_SYS_PACCT"
                 "~CAP_SYS_PTRACE"
+                "~CAP_SYS_RAWIO"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
