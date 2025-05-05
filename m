From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/initrd-ssh: include sshd-auth binary in initrd
Date: Mon, 05 May 2025 15:13:28 +0000
Message-ID: <404396.patch.3b42616f4b38@nixpkgs.nixlore.dev>
In-Reply-To: <404396@nixpkgs.nixlore.dev>
References: <404396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404396/commits/3b42616f4b389f54960825f5bc912c10cd848052
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-ssh.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 474f89e1ccf3..76d036766101 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -210,6 +210,7 @@ in
           }
 
           ${optionalString (!config.boot.initrd.systemd.enable) ''
+            SshdAuthPath /bin/sshd-auth
             SshdSessionPath /bin/sshd-session
           ''}
 
@@ -239,6 +240,7 @@ in
 
       boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
         copy_bin_and_libs ${package}/bin/sshd
+        copy_bin_and_libs ${package}/libexec/sshd-auth
         copy_bin_and_libs ${package}/libexec/sshd-session
         cp -pv ${pkgs.glibc.out}/lib/libnss_files.so.* $out/lib
       '';
@@ -328,6 +330,7 @@ in
         };
         storePaths = [
           "${package}/bin/sshd"
+          "${package}/libexec/sshd-auth"
           "${package}/libexec/sshd-session"
         ];
 
