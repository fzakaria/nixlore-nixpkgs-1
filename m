From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-install: clear executable cache after entering chroot
Date: Mon, 11 Nov 2024 20:35:53 +0000
Message-ID: <355269.patch.5d470b88351c@nixpkgs.nixlore.dev>
In-Reply-To: <355269@nixpkgs.nixlore.dev>
References: <355269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355269/commits/5d470b88351c1970b12849c251c899460415f656
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clear the cache for executable locations after entering the chroot. The cached locations are no longer valid there.

This resolves problems with nixos-install failing to find binaries from coreutils as witnessed in https://github.com/NixOS/nixpkgs/issues/241356.
---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index b428406f95a2..2a592223a921 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -246,6 +246,8 @@ if [[ -z $noBootLoader ]]; then
     export mountPoint
     NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -c "$(cat <<'EOF'
       set -e
+      # Clear the cache for executable locations. They were invalidated by the chroot.
+      hash -r
       # Create a bind mount for each of the mount points inside the target file
       # system. This preserves the validity of their absolute paths after changing
       # the root with `nixos-enter`.
