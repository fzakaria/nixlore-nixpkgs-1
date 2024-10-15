From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/49] sshd: Disallow various process nice value manipulations
Date: Tue, 15 Oct 2024 06:52:57 +0000
Message-ID: <348701.patch.33d67f65d51b@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/33d67f65d51b2bb8ecd1c5223be6262746b93ba6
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
index 7d3a23c1eae9..1e4745790a80 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -882,6 +882,7 @@ in
                 "~CAP_SYS_ADMIN"
                 "~CAP_SYS_BOOT"
                 "~CAP_SYS_MODULE"
+                "~CAP_SYS_NICE"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
