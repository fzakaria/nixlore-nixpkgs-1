From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/49] sshd: Disallow loading and unloading kernel modules
Date: Tue, 15 Oct 2024 06:52:56 +0000
Message-ID: <348701.patch.22e9b18540a6@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/22e9b18540a6784340d5ff17fe1b8a03de7ac50e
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
index 39f0733f69d6..7d3a23c1eae9 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -881,6 +881,7 @@ in
                 "~CAP_SYSLOG"
                 "~CAP_SYS_ADMIN"
                 "~CAP_SYS_BOOT"
+                "~CAP_SYS_MODULE"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
