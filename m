From: =?utf-8?q?Bogdan-Cristian_T=C4=83t=C4=83roiu?= <b.tataroiu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: Fix fsck.xfs failing due to missing sh
Date: Tue, 01 Jul 2025 15:57:09 +0000
Message-ID: <421544.patch.35b1c349e3a1@nixpkgs.nixlore.dev>
In-Reply-To: <421544@nixpkgs.nixlore.dev>
References: <421544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421544/commits/35b1c349e3a12762c1c1b95db425b24bcc61f20e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running with a xfs root partition and using systemd for stage 1
initrd, I noticed in journalctl that fsck.xfs always failed to execute.

The issue is that it is trying to use the below sh interpreter:

`#!/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/sh -f`

but the file does not exist in the initrd image.

/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/**bash**
exists since it gets pulled in by some package, but the rest of the
directory is not being pulled in.

boot/systemd/initrd.nix mentions that xfs_progs references the sh
interpreter and seems to explicitly try to address this by adding
${pkgs.bash}/bin to storePaths, but that's the wrong bash package.

Update the `storePaths` value to pull in `pkgs.bashNonInteractive`
rather than `pkgs.bash`.

(cherry picked from commit 3332613adda6c22f06d17002db812ba47f239772)
---
 nixos/modules/system/boot/systemd/initrd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 8057ecba1241..c57425179aec 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -538,7 +538,7 @@ in
           # required for services generated with writeShellScript and friends
           pkgs.runtimeShell
           # some tools like xfs still want the sh symlink
-          "${pkgs.bash}/bin"
+          "${pkgs.bashNonInteractive}/bin"
 
           # so NSS can look up usernames
           "${pkgs.glibc}/lib/libnss_files.so.2"
