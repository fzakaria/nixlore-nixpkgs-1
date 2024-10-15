From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/49] sshd: Disallow MAC configuration or state changes
Date: Tue, 15 Oct 2024 06:52:46 +0000
Message-ID: <348701.patch.fbc06a94fc28@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/fbc06a94fc28d3af7ec75057f7ec52764882062a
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
index 9bc8924a3471..196fc5dea5e7 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -870,6 +870,7 @@ in
                 "~CAP_KILL"
                 "~CAP_LEASE"
                 "~CAP_LINUX_IMMUTABLE"
+                "~CAP_MAC_ADMIN"
                 "~CAP_SETFCAP"
               ];
               ExecStart =
