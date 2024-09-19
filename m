From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos-enter: move to pkgs/by-name
Date: Thu, 19 Sep 2024 17:18:19 +0000
Message-ID: <343075.patch.825f6ffa9e0d@nixpkgs.nixlore.dev>
In-Reply-To: <343075@nixpkgs.nixlore.dev>
References: <343075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343075/commits/825f6ffa9e0d7f51b3cb90886ed5c19fd1cf6a26
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/manpages/nixos-enter.8    |  72 ------------
 nixos/modules/installer/tools/nixos-enter.sh  | 110 ------------------
 nixos/modules/installer/tools/tools.nix       |  11 +-
 pkgs/by-name/ni/nixos-enter/nixos-enter.8     |  72 ++++++++++++
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh    | 110 ++++++++++++++++++
 pkgs/by-name/ni/nixos-enter/package.nix       |  28 +++++
 6 files changed, 211 insertions(+), 192 deletions(-)
 delete mode 100644 nixos/modules/installer/tools/manpages/nixos-enter.8
 delete mode 100755 nixos/modules/installer/tools/nixos-enter.sh
 create mode 100644 pkgs/by-name/ni/nixos-enter/nixos-enter.8
 create mode 100755 pkgs/by-name/ni/nixos-enter/nixos-enter.sh
 create mode 100644 pkgs/by-name/ni/nixos-enter/package.nix

diff --git a/nixos/modules/installer/tools/manpages/nixos-enter.8 b/nixos/modules/installer/tools/manpages/nixos-enter.8
deleted file mode 100644
index 646f92199d62..000000000000
--- a/nixos/modules/installer/tools/manpages/nixos-enter.8
+++ /dev/null
@@ -1,72 +0,0 @@
-.Dd January 1, 1980
-.Dt nixos-enter 8
-.Os
-.Sh NAME
-.Nm nixos-enter
-.Nd run a command in a NixOS chroot environment
-.
-.
-.
-.Sh SYNOPSIS
-.Nm nixos-enter
-.Op Fl -root Ar root
-.Op Fl -system Ar system
-.Op Fl -command | c Ar shell-command
-.Op Fl -silent
-.Op Fl -help
-.Op Fl - Ar arguments ...
-.
-.
-.
-.Sh DESCRIPTION
-This command runs a command in a NixOS chroot environment, that is, in a filesystem hierarchy previously prepared using
-.Xr nixos-install 8 .
-.
-.
-.
-.Sh OPTIONS
-.Bl -tag -width indent
-.It Fl -root Ar root
-The path to the NixOS system you want to enter. It defaults to
-.Pa /mnt Ns
-\&.
-.It Fl -system Ar system
-The NixOS system configuration to use. It defaults to
-.Pa /nix/var/nix/profiles/system Ns
-\&. You can enter a previous NixOS configuration by specifying a path such as
-.Pa /nix/var/nix/profiles/system-106-link Ns
-\&.
-.
-.It Fl -command Ar shell-command , Fl c Ar shell-command
-The bash command to execute.
-.
-.It Fl -silent
-Suppresses all output from the activation script of the target system.
-.
-.It Fl -
-Interpret the remaining arguments as the program name and arguments to be invoked.
-The program is not executed in a shell.
-.El
-.
-.
-.
-.Sh EXAMPLES
-.Bl -tag -width indent
-.It Ic nixos-enter --root /mnt
-Start an interactive shell in the NixOS installation in
-.Pa /mnt Ns .
-.
-.It Ic nixos-enter -c 'ls -l /; cat /proc/mounts'
-Run a shell command.
-.
-.It Ic nixos-enter -- cat /proc/mounts
-Run a non-shell command.
-.El
-.
-.
-.
-.Sh AUTHORS
-.An -nosplit
-.An Eelco Dolstra
-and
-.An the Nixpkgs/NixOS contributors
diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
deleted file mode 100755
index 9141cc285702..000000000000
--- a/nixos/modules/installer/tools/nixos-enter.sh
+++ /dev/null
@@ -1,110 +0,0 @@
-#! @runtimeShell@
-# shellcheck shell=bash
-
-set -e
-
-# Re-exec ourselves in a private mount namespace so that our bind
-# mounts get cleaned up automatically.
-if [ -z "$NIXOS_ENTER_REEXEC" ]; then
-    export NIXOS_ENTER_REEXEC=1
-    if [ "$(id -u)" != 0 ]; then
-        extraFlags="-r"
-    fi
-    exec unshare --fork --mount --uts --mount-proc --pid $extraFlags -- "$0" "$@"
-else
-    mount --make-rprivate /
-fi
-
-mountPoint=/mnt
-system=/nix/var/nix/profiles/system
-command=("$system/sw/bin/bash" "--login")
-silent=0
-
-while [ "$#" -gt 0 ]; do
-    i="$1"; shift 1
-    case "$i" in
-        --root)
-            mountPoint="$1"; shift 1
-            ;;
-        --system)
-            system="$1"; shift 1
-            ;;
-        --help)
-            exec man nixos-enter
-            exit 1
-            ;;
-        --command|-c)
-            command=("$system/sw/bin/bash" "-c" "$1")
-            shift 1
-            ;;
-        --silent)
-            silent=1
-            ;;
-        --)
-            command=("$@")
-            break
-            ;;
-        *)
-            echo "$0: unknown option \`$i'"
-            exit 1
-            ;;
-    esac
-done
-
-if [[ ! -e $mountPoint/etc/NIXOS ]]; then
-    echo "$0: '$mountPoint' is not a NixOS installation" >&2
-    exit 126
-fi
-
-mkdir -p "$mountPoint/dev" "$mountPoint/sys"
-chmod 0755 "$mountPoint/dev" "$mountPoint/sys"
-mount --rbind /dev "$mountPoint/dev"
-mount --rbind /sys "$mountPoint/sys"
-
-# modified from https://github.com/archlinux/arch-install-scripts/blob/bb04ab435a5a89cd5e5ee821783477bc80db797f/arch-chroot.in#L26-L52
-chroot_add_resolv_conf() {
-    local chrootDir="$1" resolvConf="$1/etc/resolv.conf"
-
-    [[ -e /etc/resolv.conf ]] || return 0
-
-    # Handle resolv.conf as a symlink to somewhere else.
-    if [[ -L "$resolvConf" ]]; then
-      # readlink(1) should always give us *something* since we know at this point
-      # it's a symlink. For simplicity, ignore the case of nested symlinks.
-      # We also ignore the possibility of `../`s escaping the root.
-      resolvConf="$(readlink "$resolvConf")"
-      if [[ "$resolvConf" = /* ]]; then
-        resolvConf="$chrootDir$resolvConf"
-      else
-        resolvConf="$chrootDir/etc/$resolvConf"
-      fi
-    fi
-
-    # ensure file exists to bind mount over
-    if [[ ! -f "$resolvConf" ]]; then
-      install -Dm644 /dev/null "$resolvConf" || return 1
-    fi
-
-    mount --bind /etc/resolv.conf "$resolvConf"
-}
-
-chroot_add_resolv_conf "$mountPoint" || echo "$0: failed to set up resolv.conf" >&2
-
-(
-    # If silent, write both stdout and stderr of activation script to /dev/null
-    # otherwise, write both streams to stderr of this process
-    if [ "$silent" -eq 1 ]; then
-        exec 2>/dev/null
-    fi
-
-    # Run the activation script. Set $LOCALE_ARCHIVE to suppress some Perl locale warnings.
-    LOCALE_ARCHIVE="$system/sw/lib/locale/locale-archive" IN_NIXOS_ENTER=1 chroot "$mountPoint" "$system/activate" 1>&2 || true
-
-    # Create /tmp. This is needed for nix-build and the NixOS activation script to work.
-    # Hide the unhelpful "failed to replace specifiers" errors caused by missing /etc/machine-id.
-    chroot "$mountPoint" "$system/sw/bin/systemd-tmpfiles" --create --remove -E 2> /dev/null || true
-)
-
-unset TMPDIR
-
-exec chroot "$mountPoint" "${command[@]}"
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 3d227eebc2d3..3a89b7663385 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -64,16 +64,7 @@ let
     manPage = ./manpages/nixos-version.8;
   };
 
-  nixos-enter = makeProg {
-    name = "nixos-enter";
-    src = ./nixos-enter.sh;
-    inherit (pkgs) runtimeShell;
-    path = makeBinPath [
-      pkgs.util-linuxMinimal
-    ];
-    manPage = ./manpages/nixos-enter.8;
-  };
-
+  inherit (pkgs) nixos-enter;
 in
 
 {
diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.8 b/pkgs/by-name/ni/nixos-enter/nixos-enter.8
new file mode 100644
index 000000000000..646f92199d62
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.8
@@ -0,0 +1,72 @@
+.Dd January 1, 1980
+.Dt nixos-enter 8
+.Os
+.Sh NAME
+.Nm nixos-enter
+.Nd run a command in a NixOS chroot environment
+.
+.
+.
+.Sh SYNOPSIS
+.Nm nixos-enter
+.Op Fl -root Ar root
+.Op Fl -system Ar system
+.Op Fl -command | c Ar shell-command
+.Op Fl -silent
+.Op Fl -help
+.Op Fl - Ar arguments ...
+.
+.
+.
+.Sh DESCRIPTION
+This command runs a command in a NixOS chroot environment, that is, in a filesystem hierarchy previously prepared using
+.Xr nixos-install 8 .
+.
+.
+.
+.Sh OPTIONS
+.Bl -tag -width indent
+.It Fl -root Ar root
+The path to the NixOS system you want to enter. It defaults to
+.Pa /mnt Ns
+\&.
+.It Fl -system Ar system
+The NixOS system configuration to use. It defaults to
+.Pa /nix/var/nix/profiles/system Ns
+\&. You can enter a previous NixOS configuration by specifying a path such as
+.Pa /nix/var/nix/profiles/system-106-link Ns
+\&.
+.
+.It Fl -command Ar shell-command , Fl c Ar shell-command
+The bash command to execute.
+.
+.It Fl -silent
+Suppresses all output from the activation script of the target system.
+.
+.It Fl -
+Interpret the remaining arguments as the program name and arguments to be invoked.
+The program is not executed in a shell.
+.El
+.
+.
+.
+.Sh EXAMPLES
+.Bl -tag -width indent
+.It Ic nixos-enter --root /mnt
+Start an interactive shell in the NixOS installation in
+.Pa /mnt Ns .
+.
+.It Ic nixos-enter -c 'ls -l /; cat /proc/mounts'
+Run a shell command.
+.
+.It Ic nixos-enter -- cat /proc/mounts
+Run a non-shell command.
+.El
+.
+.
+.
+.Sh AUTHORS
+.An -nosplit
+.An Eelco Dolstra
+and
+.An the Nixpkgs/NixOS contributors
diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
new file mode 100755
index 000000000000..9141cc285702
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -0,0 +1,110 @@
+#! @runtimeShell@
+# shellcheck shell=bash
+
+set -e
+
+# Re-exec ourselves in a private mount namespace so that our bind
+# mounts get cleaned up automatically.
+if [ -z "$NIXOS_ENTER_REEXEC" ]; then
+    export NIXOS_ENTER_REEXEC=1
+    if [ "$(id -u)" != 0 ]; then
+        extraFlags="-r"
+    fi
+    exec unshare --fork --mount --uts --mount-proc --pid $extraFlags -- "$0" "$@"
+else
+    mount --make-rprivate /
+fi
+
+mountPoint=/mnt
+system=/nix/var/nix/profiles/system
+command=("$system/sw/bin/bash" "--login")
+silent=0
+
+while [ "$#" -gt 0 ]; do
+    i="$1"; shift 1
+    case "$i" in
+        --root)
+            mountPoint="$1"; shift 1
+            ;;
+        --system)
+            system="$1"; shift 1
+            ;;
+        --help)
+            exec man nixos-enter
+            exit 1
+            ;;
+        --command|-c)
+            command=("$system/sw/bin/bash" "-c" "$1")
+            shift 1
+            ;;
+        --silent)
+            silent=1
+            ;;
+        --)
+            command=("$@")
+            break
+            ;;
+        *)
+            echo "$0: unknown option \`$i'"
+            exit 1
+            ;;
+    esac
+done
+
+if [[ ! -e $mountPoint/etc/NIXOS ]]; then
+    echo "$0: '$mountPoint' is not a NixOS installation" >&2
+    exit 126
+fi
+
+mkdir -p "$mountPoint/dev" "$mountPoint/sys"
+chmod 0755 "$mountPoint/dev" "$mountPoint/sys"
+mount --rbind /dev "$mountPoint/dev"
+mount --rbind /sys "$mountPoint/sys"
+
+# modified from https://github.com/archlinux/arch-install-scripts/blob/bb04ab435a5a89cd5e5ee821783477bc80db797f/arch-chroot.in#L26-L52
+chroot_add_resolv_conf() {
+    local chrootDir="$1" resolvConf="$1/etc/resolv.conf"
+
+    [[ -e /etc/resolv.conf ]] || return 0
+
+    # Handle resolv.conf as a symlink to somewhere else.
+    if [[ -L "$resolvConf" ]]; then
+      # readlink(1) should always give us *something* since we know at this point
+      # it's a symlink. For simplicity, ignore the case of nested symlinks.
+      # We also ignore the possibility of `../`s escaping the root.
+      resolvConf="$(readlink "$resolvConf")"
+      if [[ "$resolvConf" = /* ]]; then
+        resolvConf="$chrootDir$resolvConf"
+      else
+        resolvConf="$chrootDir/etc/$resolvConf"
+      fi
+    fi
+
+    # ensure file exists to bind mount over
+    if [[ ! -f "$resolvConf" ]]; then
+      install -Dm644 /dev/null "$resolvConf" || return 1
+    fi
+
+    mount --bind /etc/resolv.conf "$resolvConf"
+}
+
+chroot_add_resolv_conf "$mountPoint" || echo "$0: failed to set up resolv.conf" >&2
+
+(
+    # If silent, write both stdout and stderr of activation script to /dev/null
+    # otherwise, write both streams to stderr of this process
+    if [ "$silent" -eq 1 ]; then
+        exec 2>/dev/null
+    fi
+
+    # Run the activation script. Set $LOCALE_ARCHIVE to suppress some Perl locale warnings.
+    LOCALE_ARCHIVE="$system/sw/lib/locale/locale-archive" IN_NIXOS_ENTER=1 chroot "$mountPoint" "$system/activate" 1>&2 || true
+
+    # Create /tmp. This is needed for nix-build and the NixOS activation script to work.
+    # Hide the unhelpful "failed to replace specifiers" errors caused by missing /etc/machine-id.
+    chroot "$mountPoint" "$system/sw/bin/systemd-tmpfiles" --create --remove -E 2> /dev/null || true
+)
+
+unset TMPDIR
+
+exec chroot "$mountPoint" "${command[@]}"
diff --git a/pkgs/by-name/ni/nixos-enter/package.nix b/pkgs/by-name/ni/nixos-enter/package.nix
new file mode 100644
index 000000000000..a548eed4092e
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-enter/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  substituteAll,
+  runtimeShell,
+  installShellFiles,
+  util-linuxMinimal,
+}:
+substituteAll {
+  name = "nixos-enter";
+  src = ./nixos-enter.sh;
+
+  inherit runtimeShell;
+
+  path = lib.makeBinPath [
+    util-linuxMinimal
+  ];
+
+  dir = "bin";
+  isExecutable = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage ${./nixos-enter.8}
+  '';
+
+  meta.mainProgram = "nixos-enter";
+}
