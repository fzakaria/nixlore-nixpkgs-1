From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix ssh in initrd for systemd-initrd
Date: Mon, 01 Jul 2024 15:43:32 +0000
Message-ID: <323834.patch.80912735bffc@nixpkgs.nixlore.dev>
In-Reply-To: <323834@nixpkgs.nixlore.dev>
References: <323834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323834/commits/80912735bffc12f1a9e60f31296ea0062d19103d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in https://github.com/NixOS/nixpkgs/pull/323753

(cherry picked from commit 79d81166713174e8e49df67f866cf1123c86b8ec)
---
 nixos/modules/system/boot/initrd-ssh.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 9ce5a85b4f07..85cb8022b1e5 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -261,7 +261,10 @@ in
             config.boot.initrd.network.ssh.authorizedKeys ++
             (map (file: lib.fileContents file) config.boot.initrd.network.ssh.authorizedKeyFiles));
       };
-      storePaths = ["${package}/bin/sshd"];
+      storePaths = [
+        "${package}/bin/sshd"
+        "${package}/libexec/sshd-session"
+      ];
 
       services.sshd = {
         description = "SSH Daemon";
