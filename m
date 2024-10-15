From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/49] sshd: Disallow low-level packet socket address family
Date: Tue, 15 Oct 2024 06:53:08 +0000
Message-ID: <348701.patch.f97659b58dd6@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/f97659b58dd631647f1a46996a359a37cdfec388
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by `systemd-analyze security sshd`.

See `man 5 systemd.exec` and `man 2 socket` for details.
---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 83689f46d403..85eb3ee39d81 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -902,6 +902,7 @@ in
               LockPersonality = true;
               RestrictAddressFamilies = [
                 "~AF_NETLINK"
+                "~AF_PACKET"
               ];
               RestrictNamespaces = [
                 "~cgroup"
