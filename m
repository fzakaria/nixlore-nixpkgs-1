From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: substitute absolute path in arc_summary to modinfo
Date: Thu, 14 Nov 2024 21:46:09 +0000
Message-ID: <356006.patch.9b6f2df0b69a@nixpkgs.nixlore.dev>
In-Reply-To: <356006@nixpkgs.nixlore.dev>
References: <356006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356006/commits/9b6f2df0b69aa320aa03169b9ce5045b684810d7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 3f6a1c71dc75..d267de0eb175 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -95,11 +95,14 @@ let
       substituteInPlace ./config/zfs-build.m4 \
         --replace-fail "bashcompletiondir=/etc/bash_completion.d" \
           "bashcompletiondir=$out/share/bash-completion/completions"
+
+      substituteInPlace ./cmd/arc_summary --replace-fail "/sbin/modinfo" "modinfo"
     '' + optionalString (!isAtLeast22Series) ''
       substituteInPlace ./etc/zfs/Makefile.am --replace-fail "\$(sysconfdir)/zfs" "$out/etc/zfs"
 
       find ./contrib/initramfs -name Makefile.am -exec sed -i -e 's|/usr/share/initramfs-tools|'$out'/share/initramfs-tools|g' {} \;
 
+      substituteInPlace ./cmd/arc_summary/arc_summary3 --replace-fail "/sbin/modinfo" "modinfo"
       substituteInPlace ./cmd/vdev_id/vdev_id \
         --replace-fail "PATH=/bin:/sbin:/usr/bin:/usr/sbin" \
         "PATH=${makeBinPath [ coreutils gawk gnused gnugrep systemd ]}"
