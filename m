From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos-enter: inherit parent PID namespace
Date: Sun, 17 Nov 2024 21:59:49 +0000
Message-ID: <356818.patch.798aa80b7d5e@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818/commits/798aa80b7d5e38ec6bb1f5b0739eca2283e5dfac
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the creation of a new PID namespace during nixos-enter so that
systemd doesn't detect the child process as being in a "container". In
systemd v257, container detection slightly changed to check if the
process is a part of the root PID namespace (see https://github.com/systemd/systemd/blob/96c4d9d94d06c6c0a8b68be376505f8d8b5eba2b/src/basic/virt.c#L735).
Tooling such as `bootctl` will not perform certain actions if it detects
we are in a container, such as not populating EFI variables. This
results in broken systemd-boot VM tests.
---
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index 214ab7dfbda4..34bf9650aaf8 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -12,7 +12,7 @@ if [ -z "$NIXOS_ENTER_REEXEC" ]; then
     if [ "$(id -u)" != 0 ]; then
         extraFlags="-r"
     fi
-    exec unshare --fork --mount --uts --mount-proc --pid $extraFlags -- "$0" "$@"
+    exec unshare --fork --mount --uts --mount-proc $extraFlags -- "$0" "$@"
 else
     mount --make-rprivate /
 fi
