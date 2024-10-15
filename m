From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/49] sshd: Restrict namespaces
Date: Tue, 15 Oct 2024 06:53:05 +0000
Message-ID: <348701.patch.5e3b6776bf33@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/5e3b6776bf335e597e808ff3085c562008e74f99
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by `systemd-analyze security sshd`.

See `man 5 systemd.exec` for details.
---
 nixos/modules/services/networking/ssh/sshd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index b812100afa56..f2687588add0 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -899,6 +899,15 @@ in
                 # don't detach into a daemon process
                 + "-f /etc/ssh/sshd_config";
               KillMode = "process";
+              RestrictNamespaces = [
+                "~cgroup"
+                "~ipc"
+                "~mnt"
+                "~net"
+                "~pid"
+                "~user"
+                "~uts"
+              ];
               SystemCallFilter = [
                 "~@clock"
                 "~@cpu-emulation"
