From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/49] sshd: Disallow various resource operations
Date: Tue, 15 Oct 2024 06:53:01 +0000
Message-ID: <348701.patch.65f5afa69f5c@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/65f5afa69f5c6a5ff9053b96aafdbd2364cfcfc6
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
index fbe81f546018..05527e0c669a 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -886,6 +886,7 @@ in
                 "~CAP_SYS_PACCT"
                 "~CAP_SYS_PTRACE"
                 "~CAP_SYS_RAWIO"
+                "~CAP_SYS_RESOURCE"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
