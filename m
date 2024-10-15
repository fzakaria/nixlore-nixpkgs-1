From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/49] sshd: Disallow privileged syslog(2) operations
Date: Tue, 15 Oct 2024 06:52:53 +0000
Message-ID: <348701.patch.2b160beedb1c@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/2b160beedb1cd225d8c2951ce469f239fbd3b0f1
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
index 90b5ef892d2a..5ba7e7bebaca 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -878,6 +878,7 @@ in
                 "~CAP_NET_RAW"
                 "~CAP_SETFCAP"
                 "~CAP_SETPCAP"
+                "~CAP_SYSLOG"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
