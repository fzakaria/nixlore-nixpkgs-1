From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/49] sshd: Disallow setting system clock
Date: Tue, 15 Oct 2024 06:53:02 +0000
Message-ID: <348701.patch.65620bfb1af3@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/65620bfb1af376afdf8bd80339a9f2dd8aea42a6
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
index 05527e0c669a..a513d6faca60 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -887,6 +887,7 @@ in
                 "~CAP_SYS_PTRACE"
                 "~CAP_SYS_RAWIO"
                 "~CAP_SYS_RESOURCE"
+                "~CAP_SYS_TIME"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
