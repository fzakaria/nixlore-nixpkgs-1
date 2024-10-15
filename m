From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/49] sshd: Disallow waking up the system
Date: Tue, 15 Oct 2024 06:53:04 +0000
Message-ID: <348701.patch.e79dfbb86eeb@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/e79dfbb86eebedb152c521709809eade70b3579b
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
index cc67a150eed6..b812100afa56 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -889,6 +889,7 @@ in
                 "~CAP_SYS_RESOURCE"
                 "~CAP_SYS_TIME"
                 "~CAP_SYS_TTY_CONFIG"
+                "~CAP_WAKE_ALARM"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
