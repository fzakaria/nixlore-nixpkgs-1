From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: source /etc/profile to account for changed PATH
Date: Sun, 15 Dec 2024 17:50:45 +0000
Message-ID: <365403.patch.d36f480be4ef@nixpkgs.nixlore.dev>
In-Reply-To: <365403@nixpkgs.nixlore.dev>
References: <365403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365403/commits/d36f480be4ef7f0881cd8f634c32fbc0566aedd0
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5d470b88351c1970b12849c251c899460415f656 did not fix all problems with nixos-install, since nixos-install / nixos-enter actually did not source the target systems /etc/profile at all. So binaries with differing paths between the host and target system of the chroot were still not found.
Sourcing it the profile also resets the executable cache of bash as a side effect, because PATH changes.
---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 2a592223a921..a6598ca9a0e8 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -246,8 +246,8 @@ if [[ -z $noBootLoader ]]; then
     export mountPoint
     NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -c "$(cat <<'EOF'
       set -e
-      # Clear the cache for executable locations. They were invalidated by the chroot.
-      hash -r
+      # We need the right PATH from the target system and nixos-enter -c [...] does not call bash with --profile, so we source it here.
+      . /etc/profile
       # Create a bind mount for each of the mount points inside the target file
       # system. This preserves the validity of their absolute paths after changing
       # the root with `nixos-enter`.
