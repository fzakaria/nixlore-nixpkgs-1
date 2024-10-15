From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/49] sshd: Disallow tracing arbitrary processes using ptrace(2) and more
Date: Tue, 15 Oct 2024 06:52:59 +0000
Message-ID: <348701.patch.687dfb723fd7@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/687dfb723fd7cd43f5945a4bd24b72e2c03e613e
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
index 3e90c8431941..314127c926b5 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -884,6 +884,7 @@ in
                 "~CAP_SYS_MODULE"
                 "~CAP_SYS_NICE"
                 "~CAP_SYS_PACCT"
+                "~CAP_SYS_PTRACE"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
