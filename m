From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmpfiles.d permissions not applied on activation
Date: Sat, 05 Jul 2025 13:45:54 +0000
Message-ID: <365584.c3038959524@nixpkgs.nixlore.dev>
In-Reply-To: <365584@nixpkgs.nixlore.dev>
References: <365584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365584#issuecomment-3038959524
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Just encountered it again. Running tmpfiles manually just casually does the thing:
```
Running create action for entry a /home/muxa-dev
Setting access ACL u::rwx,u:caddy:r-x,g::---,m::r-x,o::--- on /home/muxa-dev
```

Permissions before:
```
# getfacl /home/muxa-dev/
getfacl: Removing leading '/' from absolute path names
# file: home/muxa-dev/
# owner: muxa-dev
# group: users
user::rwx
user:caddy:r-x                  #effective:---
group::---
mask::---
other::---
```
after:
```
# getfacl /home/muxa-dev/
getfacl: Removing leading '/' from absolute path names
# file: home/muxa-dev/
# owner: muxa-dev
# group: users
user::rwx
user:caddy:r-x
group::---
mask::r-x
other::---
```

full log:
```
# SYSTEMD_LOG_LEVEL=debug systemd-tmpfiles --create
Looking for configuration files in (higher priority first):
        /etc/tmpfiles.d
        /run/tmpfiles.d
        /usr/local/lib/tmpfiles.d
        /usr/lib/tmpfiles.d
        /nix/store/ymmaa926pv3f3wlgpw9y1aygdvqi1m7j-systemd-257.6/lib/tmpfiles.d
Reading config file "/etc/tmpfiles.d/00-nixos.conf"…
/etc/tmpfiles.d/00-nixos.conf:11: Ignoring entry D! "/tmp" because --boot is not specified.
/etc/tmpfiles.d/00-nixos.conf:17: Ignoring entry R! "/etc/group.lock" because --boot is not specified.
/etc/tmpfiles.d/00-nixos.conf:18: Ignoring entry R! "/etc/passwd.lock" because --boot is not specified.
/etc/tmpfiles.d/00-nixos.conf:19: Ignoring entry R! "/etc/shadow.lock" because --boot is not specified.
/etc/tmpfiles.d/00-nixos.conf:20: Ignoring entry R! "/nix/var/nix/gcroots/tmp" because --boot is not specified.
/etc/tmpfiles.d/00-nixos.conf:21: Ignoring entry R! "/nix/var/nix/temproots" because --boot is not specified.
Reading config file "/etc/tmpfiles.d/home.conf"…
Reading config file "/etc/tmpfiles.d/journal-nocow.conf"…
Reading config file "/etc/tmpfiles.d/lvm2.conf"…
Reading config file "/etc/tmpfiles.d/nix-daemon.conf"…

Reading config file "/etc/tmpfiles.d/ssh-root-provision.conf"…
/etc/tmpfiles.d/ssh-root-provision.conf:3: Credential 'ssh.authorized_keys.root' not specified, skipping line.
Reading config file "/etc/tmpfiles.d/static-nodes-permissions.conf"…
Reading config file "/run/tmpfiles.d/static-nodes.conf"…
/run/tmpfiles.d/static-nodes.conf:1: Ignoring entry c! "/dev/autofs" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:2: Ignoring entry c! "/dev/fuse" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:3: Ignoring entry c! "/dev/cuse" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:4: Ignoring entry c! "/dev/btrfs-control" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:5: Ignoring entry c! "/dev/nvram" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:6: Ignoring entry c! "/dev/loop-control" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:8: Ignoring entry c! "/dev/net/tun" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:9: Ignoring entry c! "/dev/ppp" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:10: Ignoring entry c! "/dev/uinput" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:12: Ignoring entry c! "/dev/mapper/control" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:13: Ignoring entry c! "/dev/uhid" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:15: Ignoring entry c! "/dev/vfio/vfio" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:16: Ignoring entry c! "/dev/userio" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:17: Ignoring entry c! "/dev/vhci" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:18: Ignoring entry c! "/dev/vhost-net" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:19: Ignoring entry c! "/dev/vhost-vsock" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:21: Ignoring entry c! "/dev/snd/timer" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:23: Ignoring entry c! "/dev/snd/seq" because --boot is not specified.
/run/tmpfiles.d/static-nodes.conf:24: Ignoring entry c! "/dev/rfkill" because --boot is not specified.
Reading config file "/etc/tmpfiles.d/systemd-nologin.conf"…
/etc/tmpfiles.d/systemd-nologin.conf:10: Ignoring entry f+! "/run/nologin" because --boot is not specified.
Reading config file "/etc/tmpfiles.d/systemd-nspawn.conf"…
/etc/tmpfiles.d/systemd-nspawn.conf:22: Ignoring entry R! "/var/lib/machines/.#*" because --boot is not specified.
/etc/tmpfiles.d/systemd-nspawn.conf:23: Ignoring entry R! "/.#machine.*" because --boot is not specified.
Reading config file "/etc/tmpfiles.d/systemd-tmp.conf"…
/etc/tmpfiles.d/systemd-tmp.conf:17: Ignoring entry R! "/tmp/systemd-private-*" because --boot is not specified.
/etc/tmpfiles.d/systemd-tmp.conf:18: Ignoring entry R! "/var/tmp/systemd-private-*" because --boot is not specified.
/etc/tmpfiles.d/systemd-tmp.conf:23: Ignoring entry r! "/var/lib/systemd/coredump/.#*" because --boot is not specified.
Reading config file "/etc/tmpfiles.d/systemd.conf"…
/etc/tmpfiles.d/systemd.conf:11: Ignoring entry f+! "/run/utmp" because --boot is not specified.
Reading config file "/etc/tmpfiles.d/tmp.conf"…
Reading config file "/etc/tmpfiles.d/var.conf"…
Reading config file "/etc/tmpfiles.d/x11.conf"…
/etc/tmpfiles.d/x11.conf:12: Ignoring entry D! "/tmp/.X11-unix" because --boot is not specified.
/etc/tmpfiles.d/x11.conf:13: Ignoring entry D! "/tmp/.ICE-unix" because --boot is not specified.
/etc/tmpfiles.d/x11.conf:14: Ignoring entry D! "/tmp/.XIM-unix" because --boot is not specified.
/etc/tmpfiles.d/x11.conf:15: Ignoring entry D! "/tmp/.font-unix" because --boot is not specified.
/etc/tmpfiles.d/x11.conf:18: Ignoring entry r! "/tmp/.X[0-9]*-lock" because --boot is not specified.
Running create action for entry Q /home
Creating directory "/home"
Found existing directory "/home".
Running create action for entry a /home/muxa-dev
Setting access ACL u::rwx,u:caddy:r-x,g::---,m::r-x,o::--- on /home/muxa-dev
Running create action for entry d /home/muxa-dev/app
Creating directory "/home/muxa-dev/app"
Found existing directory "/home/muxa-dev/app".
Running create action for entry q /var
Creating directory "/var"
Found existing directory "/var".
Running create action for entry d /var/www/muxa.studio
Creating directory "/var/www/muxa.studio"
Found existing directory "/var/www/muxa.studio".
Running create action for entry d /run/keys
Creating directory "/run/keys"
Found existing directory "/run/keys".
Running create action for entry d /run/lock
Creating directory "/run/lock"
Found existing directory "/run/lock".
Running create action for entry d /var/db
Creating directory "/var/db"
Found existing directory "/var/db".
Running create action for entry L /var/lock
Found existing symlink "/var/lock".
Running create action for entry d /nix/var
Creating directory "/nix/var"
Found existing directory "/nix/var".
Running create action for entry d /nix/var/nix/gcroots
Creating directory "/nix/var/nix/gcroots"
Found existing directory "/nix/var/nix/gcroots".
Running create action for entry L /nix/var/nix/gcroots/booted-system
Found existing symlink "/nix/var/nix/gcroots/booted-system".
Skipping mode fix for symlink /nix/var/nix/gcroots/booted-system.
Running create action for entry d /run/binfmt
Creating directory "/run/binfmt"
Found existing directory "/run/binfmt".
Running create action for entry D /var/empty
Creating directory "/var/empty"
Found existing directory "/var/empty".
Running create action for entry L /nix/var/nix/gcroots/current-system
Found existing symlink "/nix/var/nix/gcroots/current-system".
Running create action for entry d /root
Creating directory "/root"
Found existing directory "/root".
Running create action for entry f /root/.nix-channels
Running create action for entry d /lib64
Creating directory "/lib64"
Found existing directory "/lib64".
Running create action for entry L /lib64/ld-linux-x86-64.so.2
Found existing symlink "/lib64/ld-linux-x86-64.so.2".
Running create action for entry q /srv
Creating directory "/srv"
Found existing directory "/srv".
Running create action for entry d /run/lock/lvm
Creating directory "/run/lock/lvm"
Found existing directory "/run/lock/lvm".
Running create action for entry d /run/lvm
Creating directory "/run/lvm"
Found existing directory "/run/lvm".
Running create action for entry d /nix/var/nix/daemon-socket
Creating directory "/nix/var/nix/daemon-socket"
Found existing directory "/nix/var/nix/daemon-socket".
Running create action for entry d /var/lib
Creating directory "/var/lib"
Found existing directory "/var/lib".
Running create action for entry Q /var/lib/portables
Creating directory "/var/lib/portables"
Found existing directory "/var/lib/portables".
Running create action for entry d /root/.ssh
Creating directory "/root/.ssh"
Found existing directory "/root/.ssh".
Running create action for entry d /dev/net
Creating directory "/dev/net"
Found existing directory "/dev/net".
Running create action for entry d /dev/mapper
Creating directory "/dev/mapper"
Found existing directory "/dev/mapper".
Running create action for entry d /dev/vfio
Creating directory "/dev/vfio"
Found existing directory "/dev/vfio".
Running create action for entry d /dev/snd
Creating directory "/dev/snd"
Found existing directory "/dev/snd".
Running create action for entry d /dev/snd
Creating directory "/dev/snd"
Found existing directory "/dev/snd".
Running create action for entry Q /var/lib/machines
Creating directory "/var/lib/machines"
Found existing directory "/var/lib/machines".
Running create action for entry d /run/user
Creating directory "/run/user"
Found existing directory "/run/user".
Running create action for entry d /run/systemd/ask-password
Creating directory "/run/systemd/ask-password"
Found existing directory "/run/systemd/ask-password".
Running create action for entry d /run/systemd/seats
Creating directory "/run/systemd/seats"
Found existing directory "/run/systemd/seats".
Running create action for entry d /run/systemd/sessions
Creating directory "/run/systemd/sessions"
Found existing directory "/run/systemd/sessions".
Running create action for entry d /run/systemd/users
Creating directory "/run/systemd/users"
Found existing directory "/run/systemd/users".
Running create action for entry d /run/systemd/machines
Creating directory "/run/systemd/machines"
Found existing directory "/run/systemd/machines".
Running create action for entry d /run/systemd/shutdown
Creating directory "/run/systemd/shutdown"
Found existing directory "/run/systemd/shutdown".
Running create action for entry d /run/log
Creating directory "/run/log"
Found existing directory "/run/log".
Running create action for entry d /var/lib/systemd
Creating directory "/var/lib/systemd"
Found existing directory "/var/lib/systemd".
Running create action for entry d /var/lib/systemd/coredump
Creating directory "/var/lib/systemd/coredump"
Found existing directory "/var/lib/systemd/coredump".
Running create action for entry d /var/lib/systemd/ephemeral-trees
Creating directory "/var/lib/systemd/ephemeral-trees"
Found existing directory "/var/lib/systemd/ephemeral-trees".
Running create action for entry d /var/lib/private
Creating directory "/var/lib/private"
Found existing directory "/var/lib/private".
Running create action for entry d /var/log
Creating directory "/var/log"
Found existing directory "/var/log".
Running create action for entry d /var/log/private
Creating directory "/var/log/private"
Found existing directory "/var/log/private".
Running create action for entry d /var/cache
Creating directory "/var/cache"
Found existing directory "/var/cache".
Running create action for entry d /var/cache/private
Creating directory "/var/cache/private"
Found existing directory "/var/cache/private".
Running create action for entry q /tmp
Creating directory "/tmp"
Found existing directory "/tmp".
Running create action for entry q /var/tmp
Creating directory "/var/tmp"
Found existing directory "/var/tmp".
Running create action for entry L /var/run
Found existing symlink "/var/run".
Running create action for entry f /var/log/wtmp
Running create action for entry f /var/log/btmp
Running create action for entry f /var/log/lastlog
Running create action for entry d /var/spool
Creating directory "/var/spool"
Found existing directory "/var/spool".
Running create action for entry a /home/muxa-dev/app
Setting access ACL u::rwx,u:caddy:r-x,g::r-x,m::r-x,o::r-x on /home/muxa-dev/app
Running create action for entry a /var/www/muxa.studio
Setting access ACL u::rwx,u:caddy:r-x,g::r-x,m::r-x,o::r-x on /var/www/muxa.studio
Running create action for entry z /run/keys
Running create action for entry h /var/empty
Trying to set file attributes 0x00000010 on /var/empty
Running create action for entry r /lib/ld-linux.so.2
Running create action for entry a /var/log/journal
Setting access ACL u::rwx,g::r-x,g:wheel:r-x,g:adm:r-x,m::r-x,o::r-x on /var/log/journal
Setting default ACL u::rwx,g::r-x,g:wheel:r-x,g:adm:r-x,m::r-x,o::r-x on /var/log/journal
Running create action for entry h /var/log/journal
Trying to set file attributes 0x00800000 on /var/log/journal
Unable to set file attribute 0x800000 on n/a, ignoring: Operation not supported
Cannot set file attributes for '/var/log/journal', value=0x00800000, mask=0x00800000, ignoring: Operation not supported
Running create action for entry z /var/log/journal
Running create action for entry a /var/log/journal/a6297868038e4954afc02f8d0092cd72
Setting access ACL u::rwx,g::r-x,g:wheel:r-x,g:adm:r-x,m::r-x,o::r-x on /var/log/journal/a6297868038e4954afc02f8d0092cd72
Setting default ACL u::rwx,g::r-x,g:wheel:r-x,g:adm:r-x,m::r-x,o::r-x on /var/log/journal/a6297868038e4954afc02f8d0092cd72
Running create action for entry h /var/log/journal/a6297868038e4954afc02f8d0092cd72
Trying to set file attributes 0x00800000 on /var/log/journal/a6297868038e4954afc02f8d0092cd72
Unable to set file attribute 0x800000 on n/a, ignoring: Operation not supported
Cannot set file attributes for '/var/log/journal/a6297868038e4954afc02f8d0092cd72', value=0x00800000, mask=0x00800000, ignoring: Operation not supported
Running create action for entry z /var/log/journal/a6297868038e4954afc02f8d0092cd72
Running create action for entry h /var/log/journal/remote
Running create action for entry z /dev/snd/seq
Running create action for entry z /dev/snd/timer
Running create action for entry z /dev/loop-control
Running create action for entry z /dev/net/tun
Running create action for entry z /dev/fuse
Running create action for entry z /dev/vfio/vfio
Running create action for entry z /dev/kvm
Running create action for entry z /dev/vhost-net
Running create action for entry z /dev/vhost-vsock
Running create action for entry x /tmp/systemd-private-16f4ed128ee24d579833c7cf8907fb96-*
Running create action for entry X /tmp/systemd-private-16f4ed128ee24d579833c7cf8907fb96-*/tmp
Running create action for entry x /var/tmp/systemd-private-16f4ed128ee24d579833c7cf8907fb96-*
Running create action for entry X /var/tmp/systemd-private-16f4ed128ee24d579833c7cf8907fb96-*/tmp
Running create action for entry x /var/lib/systemd/coredump/.#core*.16f4ed128ee24d579833c7cf8907fb96*
Running create action for entry a /run/log/journal
Setting access ACL u::rwx,g::r-x,g:wheel:r-x,g:adm:r-x,m::r-x,o::r-x on /run/log/journal
Setting default ACL u::rwx,g::r-x,g:wheel:r-x,g:adm:r-x,m::r-x,o::r-x on /run/log/journal
Running create action for entry z /run/log/journal
Running create action for entry A /run/log/journal/a6297868038e4954afc02f8d0092cd72
Running create action for entry Z /run/log/journal/a6297868038e4954afc02f8d0092cd72
Running create action for entry a /var/log/journal/a6297868038e4954afc02f8d0092cd72/system.journal
Setting access ACL u::rw-,g::r-x,g:wheel:r--,g:adm:r--,m::r--,o::--- on /var/log/journal/a6297868038e4954afc02f8d0092cd72/system.journal
Running create action for entry z /var/log/journal/a6297868038e4954afc02f8d0092cd72/system.journal
```
