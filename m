From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Sun, 03 Mar 2024 20:07:04 +0000
Message-ID: <286360.c1975281930@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1975281930
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an observation that makes me to think that without this fix, the current usage of `--ro-bind` to /etc/mtab is simply wrong.

I tested in a bwrap-ed bash session:

**without the fix, --ro-bind**

```
$ ps aux| grep --color -oE -- '--ro-bind [^ ]* /etc/mtab'
--ro-bind /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/mtab /etc/mtab
$ ll /etc/mtab 
-r--r--r-- 1 hellwolf hellwolf 0 Mar  3 22:00 /etc/mtab
$ mount | grep mtab
proc on /etc/mtab type proc (ro,nosuid,nodev,noexec,relatime)
```

This doesn't make any sense to me, because I think the mtab is bound to a specific file under `/proc/???/mounts`.

**with the fix, --symlink**

```
$ ps aux| grep --color -oE -- '--symlink [^ ]* /etc/mtab'
--symlink /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/mtab /etc/mtab
$ ll /etc/mtab 
lrwxrwxrwx 1 hellwolf hellwolf 63 Mar  3 22:05 /etc/mtab -> /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/mtab
```

This looks more sane.

Here is a sample of the long commands when using the fix:

```
hellwolf  591409  0.0  0.0   3468  1920 pts/1    S    22:05   0:00 /nix/store/w4mrg85mlqjsiz19jzc4i1xnb7x92rad-bubblewrap-0.8.0/bin/bwrap --dev-bind /dev /dev --proc /proc --chdir /home/hellwolf/Projects/NixOS/nixpkgs.workspace/insync-mtab-bug --die-with-parent --ro-bind /nix /nix --tmpfs /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/etc --tmpfs /etc --symlink /etc/ld.so.conf /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/etc/ld.so.conf --symlink /etc/ld.so.cache /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/etc/ld.so.cache --ro-bind /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/etc/rpc /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/etc/rpc --remount-ro /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/etc --tmpfs /nix/store/x999l88j5rw8rfx9c16ba5jfrrw4l24k-glibc-2.38-44/etc --symlink /etc/ld.so.conf /nix/store/x999l88j5rw8rfx9c16ba5jfrrw4l24k-glibc-2.38-44/etc/ld.so.conf --symlink /etc/ld.so.cache /nix/store/x999l88j5rw8rfx9c16ba5jfrrw4l24k-glibc-2.38-44/etc/ld.so.cache --ro-bind /nix/store/x999l88j5rw8rfx9c16ba5jfrrw4l24k-glibc-2.38-44/etc/rpc /nix/store/x999l88j5rw8rfx9c16ba5jfrrw4l24k-glibc-2.38-44/etc/rpc --remount-ro /nix/store/x999l88j5rw8rfx9c16ba5jfrrw4l24k-glibc-2.38-44/etc --ro-bind /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/usr /usr --ro-bind /etc /.host-etc --symlink usr/bin /bin --symlink usr/lib /lib --symlink usr/lib64 /lib64 --symlink usr/sbin /sbin --symlink /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/login.defs /etc/login.defs --symlink /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/mtab /etc/mtab --symlink /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/pam.d /etc/pam.d --symlink /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/profile /etc/profile --symlink /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/profile.d /etc/profile.d --symlink /nix/store/5k8qdzq6dclw2b9y9466cy0x4bwribvy-insync-fhs/etc/rpc /etc/rpc --symlink /.host-etc/static /etc/static --symlink /.host-etc/nix /etc/nix --symlink /.host-etc/shells /etc/shells --symlink /.host-etc/bashrc /etc/bashrc --symlink /.host-etc/passwd /etc/passwd --symlink /.host-etc/group /etc/group --symlink /.host-etc/shadow /etc/shadow --symlink /.host-etc/hosts /etc/hosts --symlink /.host-etc/resolv.conf /etc/resolv.conf --symlink /.host-etc/nsswitch.conf /etc/nsswitch.conf --symlink /.host-etc/profiles /etc/profiles --symlink /.host-etc/sudoers /etc/sudoers --symlink /.host-etc/localtime /etc/localtime --symlink /.host-etc/zoneinfo /etc/zoneinfo --symlink /.host-etc/machine-id /etc/machine-id --symlink /.host-etc/os-release /etc/os-release --symlink /.host-etc/fonts /etc/fonts --symlink /.host-etc/alsa /etc/alsa --symlink /.host-etc/ssl/certs /etc/ssl/certs --symlink /.host-etc/pki /etc/pki --bind /boot /boot --bind /home /home --bind /lost+found /lost+found --bind /mnt /mnt --bind /opt /opt --bind /root /root --bind /run /run --bind /srv /srv --bind /sys /sys --bind /tmp /tmp --bind /var /var --tmpfs /tmp/.X11-unix --ro-bind-try /tmp/.X11-unix/X0 /tmp/.X11-unix/X0 /nix/store/khzgfszn0vqwkgw2110n3wkp04ymmnq3-insync-init
```
