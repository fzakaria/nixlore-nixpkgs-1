From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/49] sshd: Disallow netlink kernel user interface device socket address family
Date: Tue, 15 Oct 2024 06:53:07 +0000
Message-ID: <348701.patch.820a05d1111c@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/820a05d1111cf2cd064c893971c41268269b3a52
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by `systemd-analyze security sshd`.

See `man 5 systemd.exec` and `man 2 socket` for details.
---
 nixos/modules/services/networking/ssh/sshd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 7d5121efa1b8..83689f46d403 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -900,6 +900,9 @@ in
                 + "-f /etc/ssh/sshd_config";
               KillMode = "process";
               LockPersonality = true;
+              RestrictAddressFamilies = [
+                "~AF_NETLINK"
+              ];
               RestrictNamespaces = [
                 "~cgroup"
                 "~ipc"
