From: "leg7" <leg7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: appimage-run fails to run any appimage
Date: Fri, 24 Nov 2023 21:26:12 +0000
Message-ID: <269721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269721
X-GitHub-Login: leg7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appimage-run cannot access my filesystem and fails to run any appimage because of this.
I suspect this is due to me using impermanence and using bind mounts or something.

here is the log when trying to run an appimage:
```
[N] ~ $ appimage-run -d balenaEtcher-1.18.11-x64.AppImage                                                                                                                                         appimage-run-tests 
+ getopts x:w:dh option
+ shift 1
+ '[' -n '' ']'
++ realpath balenaEtcher-1.18.11-x64.AppImage
+ APPIMAGE=/nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage
+ shift
+ '[' -n '' ']'
+ '[' -n true ']'
+ '[' -f /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage ']'
+ apprun
++ sha256sum /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage
++ awk '{print $1}'
+ SHA256=f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50
+ export APPDIR=/nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50
+ APPDIR=/nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50
+ '[' -x /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50/squashfs-root ']'
+ '[' '!' -x /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50 ']'
++ dirname /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50
+ mkdir -p /nix/persistent/home/user/.local/cache/appimage-run
mkdir: cannot create directory ‘/nix/persistent/home/user/.local/cache/appimage-run’: Read-only file system
+ unpack /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50
+ local src=/nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage
+ local out=/nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50
+ local appimageSignature
++ LC_ALL=C
++ readelf -h /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage
++ awk 'NR==2{print $10$11;}'
+ appimageSignature=4149
+ local appimageType
++ LC_ALL=C
++ readelf -h /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage
++ awk 'NR==2{print $12;}'
+ appimageType=02
+ '[' 4149 '!=' 4149 ']'
+ case "$appimageType" in
++ LC_ALL=C
++ readelf -h /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage
++ awk 'NR==13{e_shoff=$5} NR==18{e_shentsize=$5} NR==19{e_shnum=$5} END{print e_shoff+e_shentsize*e_shnum}'
+ offset=188392
++ basename /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage
+ echo 'Uncompress balenaEtcher-1.18.11-x64.AppImage of type 02 @ offset 188392'
Uncompress balenaEtcher-1.18.11-x64.AppImage of type 02 @ offset 188392
+ unsquashfs -q -d /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50 -o 188392 /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage

FATAL ERROR: dir_scan: failed to make directory /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50, because No such file or directory
+ chmod go-w /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50
chmod: cannot access '/nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50': No such file or directory
++ basename /nix/persistent/home/user/balenaEtcher-1.18.11-x64.AppImage
+ echo 'balenaEtcher-1.18.11-x64.AppImage is now installed in /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50'
balenaEtcher-1.18.11-x64.AppImage is now installed in /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50
+ export PATH=/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin:/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/7wfya2k95zib8jl0jk5hnbn856sqcgfk-gawk-5.2.2/bin:/nix/store/k93s5p63dsyyxih5lvl0mc6f0g7svbp7-libarchive-3.7.2/bin:/nix/store/sr6v1d6zyq1afwbbfryj2cyzh48p7g2v-pv-1.8.5/bin:/nix/store/325b9q4z86is6wzxqz59x3ik2ssfxa78-squashfs-4.6.1/bin:/run/wrappers/bin:/usr/bin:/usr/sbin:/nix/persistent/home/user/.local/share/opam/default/bin:/nix/store/kbcrs84s1x8yd5bp1nq6q6ihda8nd2lp-bash-interactive-5.2-p15/bin:/nix/store/ywwjpdyhar4f3vcqf4qk77vrbr3vj5wl-patchelf-0.15.0/bin:/nix/store/7wkshj58fcsl1f3zyi67qsxgl1p8nki1-gcc-wrapper-12.2.0/bin:/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/bin:/nix/store/lyvhsvwp2pzy74fkcn7qbs5vcgy5d7vl-glibc-2.37-8-bin/bin:/nix/store/ahkfdxq8mcpsb5kvdvgqr1wv8zjngbh4-coreutils-9.1/bin:/nix/store/rbwalnmk5a6nj9mbldxzmj11gvacbrsi-binutils-wrapper-2.40/bin:/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin:/nix/store/ahkfdxq8mcpsb5kvdvgqr1wv8zjngbh4-coreutils-9.1/bin:/nix/store/4qrbfa42xyicny7vlgbbqxz07kcsjbx2-findutils-4.9.0/bin:/nix/store/6bcqajyagcc4s3azx0zqnb3rqxd7gdnv-diffutils-3.9/bin:/nix/store/gy82r5cf12hgkmhzifsyx3fp6cnf6j2l-gnused-4.9/bin:/nix/store/zrls4w5lxynqakh1jlrp03kg4bxzp9yi-gnugrep-3.7/bin:/nix/store/s3yl3l8na93v53k2cfsyz0jrb50bnk8n-gawk-5.2.1/bin:/nix/store/czy796d2241296bdy45w87cmaiig50zr-gnutar-1.34/bin:/nix/store/hdbb5ayyrz1b5hicbsb4am8vin0xxxg6-gzip-1.12/bin:/nix/store/hd573q7097cxj5q29pnc3z0rvakz7ga3-bzip2-1.0.8-bin/bin:/nix/store/nnis9ph3wj866bbs0lalbf22i5bq8yry-gnumake-4.4.1/bin:/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin:/nix/store/x4ckkjsxfl4ihl82v0bzsyxs4ay2d5b5-patch-2.7.6/bin:/nix/store/8xjzmhw6hgqmynb5f1v7aw2lvafij405-xz-5.4.3-bin/bin:/nix/store/lcjsmsxqwd4vkq2wj5mmbyjzny3i6k49-file-5.44/bin:/nix/persistent/home/user/.local/share/opam/default/bin:/run/wrappers/bin:/nix/persistent/home/user/.local/bin:/nix/persistent/home/user/.nix-profile/bin:/nix/persistent/home/user/.local/state/nix/profile/bin:/nix/persistent/home/user/.local/state/nix/profile/bin:/etc/profiles/per-user/user/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/1alqjnr40dsk7cl15l5sn5y2zdxidc1v-binutils-wrapper-2.40/bin:/nix/store/lvx8bvn5lc6aqjq2jalnq7xc9lhqbpzg-pciutils-3.10.0/bin:/nix/persistent/home/user/usr/bin
+ PATH=/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin:/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/7wfya2k95zib8jl0jk5hnbn856sqcgfk-gawk-5.2.2/bin:/nix/store/k93s5p63dsyyxih5lvl0mc6f0g7svbp7-libarchive-3.7.2/bin:/nix/store/sr6v1d6zyq1afwbbfryj2cyzh48p7g2v-pv-1.8.5/bin:/nix/store/325b9q4z86is6wzxqz59x3ik2ssfxa78-squashfs-4.6.1/bin:/run/wrappers/bin:/usr/bin:/usr/sbin:/nix/persistent/home/user/.local/share/opam/default/bin:/nix/store/kbcrs84s1x8yd5bp1nq6q6ihda8nd2lp-bash-interactive-5.2-p15/bin:/nix/store/ywwjpdyhar4f3vcqf4qk77vrbr3vj5wl-patchelf-0.15.0/bin:/nix/store/7wkshj58fcsl1f3zyi67qsxgl1p8nki1-gcc-wrapper-12.2.0/bin:/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/bin:/nix/store/lyvhsvwp2pzy74fkcn7qbs5vcgy5d7vl-glibc-2.37-8-bin/bin:/nix/store/ahkfdxq8mcpsb5kvdvgqr1wv8zjngbh4-coreutils-9.1/bin:/nix/store/rbwalnmk5a6nj9mbldxzmj11gvacbrsi-binutils-wrapper-2.40/bin:/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin:/nix/store/ahkfdxq8mcpsb5kvdvgqr1wv8zjngbh4-coreutils-9.1/bin:/nix/store/4qrbfa42xyicny7vlgbbqxz07kcsjbx2-findutils-4.9.0/bin:/nix/store/6bcqajyagcc4s3azx0zqnb3rqxd7gdnv-diffutils-3.9/bin:/nix/store/gy82r5cf12hgkmhzifsyx3fp6cnf6j2l-gnused-4.9/bin:/nix/store/zrls4w5lxynqakh1jlrp03kg4bxzp9yi-gnugrep-3.7/bin:/nix/store/s3yl3l8na93v53k2cfsyz0jrb50bnk8n-gawk-5.2.1/bin:/nix/store/czy796d2241296bdy45w87cmaiig50zr-gnutar-1.34/bin:/nix/store/hdbb5ayyrz1b5hicbsb4am8vin0xxxg6-gzip-1.12/bin:/nix/store/hd573q7097cxj5q29pnc3z0rvakz7ga3-bzip2-1.0.8-bin/bin:/nix/store/nnis9ph3wj866bbs0lalbf22i5bq8yry-gnumake-4.4.1/bin:/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin:/nix/store/x4ckkjsxfl4ihl82v0bzsyxs4ay2d5b5-patch-2.7.6/bin:/nix/store/8xjzmhw6hgqmynb5f1v7aw2lvafij405-xz-5.4.3-bin/bin:/nix/store/lcjsmsxqwd4vkq2wj5mmbyjzny3i6k49-file-5.44/bin:/nix/persistent/home/user/.local/share/opam/default/bin:/run/wrappers/bin:/nix/persistent/home/user/.local/bin:/nix/persistent/home/user/.nix-profile/bin:/nix/persistent/home/user/.local/state/nix/profile/bin:/nix/persistent/home/user/.local/state/nix/profile/bin:/etc/profiles/per-user/user/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/1alqjnr40dsk7cl15l5sn5y2zdxidc1v-binutils-wrapper-2.40/bin:/nix/store/lvx8bvn5lc6aqjq2jalnq7xc9lhqbpzg-pciutils-3.10.0/bin:/nix/persistent/home/user/usr/bin
+ wrap
+ export APPIMAGE_SILENT_INSTALL=1
+ APPIMAGE_SILENT_INSTALL=1
+ '[' -n '' ']'
+ exec /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50/AppRun
/usr/bin/appimage-exec.sh: line 89: /nix/persistent/home/user/.local/cache/appimage-run/f87bbbd1439c98b5f874f39810103669d05d5ff0bc472a7fd7b6ef8be8d47d50/AppRun: No such file or directory
```
https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/build-support/trivial-builders/default.nix#L87
This is the code for appimage-run

@ncfavier @happysalada @hsjobeki @roberth 

### Metadata
[my flake](https://github.com/leg7/flake)

```
[I] ~ [127]$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                               
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/nn818zlhq4hnx794c57adijwikdw6cqz-nix-info
copying path '/nix/store/nn818zlhq4hnx794c57adijwikdw6cqz-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231124.fc23c76`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269721
