From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Onlyoffice document server fail to start
Date: Fri, 24 Jan 2025 20:20:30 +0000
Message-ID: <352443.c2613314806@nixpkgs.nixlore.dev>
In-Reply-To: <352443@nixpkgs.nixlore.dev>
References: <352443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352443#issuecomment-2613314806
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CountingBeeps I'm haven't fixed it yet. Another thing that's slowing me down is rust rewrite of the buildFHSenv. I also have these:

working bwrap cmdline from before changes
```
/nix/store/kqyczfhf5yqf7d7rl86c6a4i0ifp650h-bubblewrap-0.8.0/bin/bwrap
--dev-bind /dev /dev
--proc /proc
--chdir /
--die-with-parent
--ro-bind /nix /nix
--tmpfs /nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/etc
--tmpfs /etc
--symlink /etc/ld.so.conf /nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/etc/ld.so.conf
--symlink /etc/ld.so.cache /nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/etc/ld.so.cache
--ro-bind /nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/etc/rpc /nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/etc/rpc
--remount-ro /nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/etc
--ro-bind /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/usr /usr
--ro-bind /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/var /var
--ro-bind /etc /.host-etc
--symlink usr/bin /bin
--symlink usr/lib /lib
--symlink usr/lib64 /lib64
--symlink usr/sbin /sbin
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/login.defs /etc/login.defs
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/logrotate.d /etc/logrotate.d
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/mtab /etc/mtab
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/nginx /etc/nginx
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/onlyoffice /etc/onlyoffice
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/pam.d /etc/pam.d
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/profile /etc/profile
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/profile.d /etc/profile.d
--symlink /nix/store/6fam82vybbfnksr5yq854v4jz8y9ysvw-onlyoffice-wrapper-fhs/etc/rpc /etc/rpc
--symlink /.host-etc/static /etc/static
--symlink /.host-etc/nix /etc/nix
--symlink /.host-etc/shells /etc/shells
--symlink /.host-etc/bashrc /etc/bashrc
--symlink /.host-etc/passwd /etc/passwd
--symlink /.host-etc/group /etc/group
--symlink /.host-etc/shadow /etc/shadow
--symlink /.host-etc/hosts /etc/hosts
--symlink /.host-etc/resolv.conf /etc/resolv.conf
--symlink /.host-etc/nsswitch.conf /etc/nsswitch.conf
--symlink /.host-etc/sudoers /etc/sudoers
--symlink /.host-etc/localtime /etc/localtime
--symlink /.host-etc/zoneinfo /etc/zoneinfo
--symlink /.host-etc/machine-id /etc/machine-id
--symlink /.host-etc/os-release /etc/os-release
--symlink /.host-etc/fonts /etc/fonts
--symlink /.host-etc/ssl/certs /etc/ssl/certs
--symlink /.host-etc/pki /etc/pki
--bind /boot /boot
--bind /home /home
--bind /root /root
--bind /run /run
--bind /srv /srv
--bind /sys /sys
--bind /tmp /tmp
--tmpfs /tmp/.X11-unix
--bind var/lib/onlyoffice/ var/lib/onlyoffice/
--bind var/lib/onlyoffice/documentserver/sdkjs/common/ var/www/onlyoffice/documentserver/sdkjs/common/
--bind var/lib/onlyoffice/documentserver/sdkjs/slide/themes/ var/www/onlyoffice/documentserver/sdkjs/slide/themes/
--bind var/lib/onlyoffice/documentserver/fonts/ var/www/onlyoffice/documentserver/fonts/
--bind var/lib/onlyoffice/documentserver/server/FileConverter/bin/ var/www/onlyoffice/documentserver/server/FileConverter/bin/ /nix/store/sv1db5lhngwkydsgcjjy99iwa0z4k6cn-onlyoffice-wrapper-init DocService/docservice /run/onlyoffice/config
```
broken bwarp cmdline
```
/nix/store/0bzql6l5iw3didwv8lwib3yy5abdzzpc-bubblewrap-0.11.0/bin/bwrap
--dev-bind /dev /dev
--proc /proc
--chdir /
--die-with-parent
--ro-bind /nix /nix
--tmpfs /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/etc
--tmpfs /etc
--symlink /etc/ld.so.conf /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/etc/ld.so.conf
--symlink /etc/ld.so.cache /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/etc/ld.so.cache
--ro-bind /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/etc/rpc /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/etc/rpc
--remount-ro /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/etc
--symlink /nix/store/ja5p6prg755fx5a7701cb35xxgwgdr31-onlyoffice-wrapper-init /init
--ro-bind /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/usr /usr
--ro-bind /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/logrotate.d /etc/logrotate.d
--ro-bind /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/nginx /etc/nginx
--ro-bind /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/onlyoffice /etc/onlyoffice
--ro-bind /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/pam.d /etc/pam.d
--ro-bind /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/profile.d /etc/profile.d
--ro-bind /etc /.host-etc
--symlink /usr/bin /bin
--symlink /usr/lib /lib
--symlink /usr/lib32 /lib32
--symlink /usr/lib64 /lib64
--symlink /usr/sbin /sbin
--symlink /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/login.defs /etc/login.defs
--symlink /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/mtab /etc/mtab
--symlink /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/profile /etc/profile
--symlink /nix/store/7sjba7q82cjrhg2x305gvg0gdr07knfk-onlyoffice-wrapper-fhsenv-rootfs/etc/rpc /etc/rpc
--symlink /.host-etc/static /etc/static
--symlink /.host-etc/nix /etc/nix
--symlink /.host-etc/shells /etc/shells
--symlink /.host-etc/bashrc /etc/bashrc
--symlink /.host-etc/passwd /etc/passwd
--symlink /.host-etc/group /etc/group
--symlink /.host-etc/shadow /etc/shadow
--symlink /.host-etc/hosts /etc/hosts
--symlink /.host-etc/resolv.conf /etc/resolv.conf
--symlink /.host-etc/nsswitch.conf /etc/nsswitch.conf
--symlink /.host-etc/sudoers /etc/sudoers
--symlink /.host-etc/localtime /etc/localtime
--symlink /.host-etc/zoneinfo /etc/zoneinfo
--symlink /.host-etc/machine-id /etc/machine-id
--symlink /.host-etc/os-release /etc/os-release
--symlink /.host-etc/fonts /etc/fonts
--symlink /.host-etc/ssl/certs /etc/ssl/certs
--symlink /.host-etc/pki /etc/pki
--bind /boot /boot
--bind /home /home
--bind /root /root
--bind /run /run
--bind /srv /srv
--bind /sys /sys
--bind /tmp /tmp
--bind /var /var
--tmpfs /tmp/.X11-unix
--bind var/lib/onlyoffice/ var/lib/onlyoffice/
--bind var/lib/onlyoffice/documentserver/sdkjs/common/ var/www/onlyoffice/documentserver/sdkjs/common/
--bind var/lib/onlyoffice/documentserver/sdkjs/slide/themes/ var/www/onlyoffice/documentserver/sdkjs/slide/themes/
--bind var/lib/onlyoffice/documentserver/fonts/ var/www/onlyoffice/documentserver/fonts/
--bind var/lib/onlyoffice/documentserver/server/FileConverter/bin/ var/www/onlyoffice/documentserver/server/FileConverter/bin/
```
If you have any experience with buildFHSenv, you're more than welcome to help :)
