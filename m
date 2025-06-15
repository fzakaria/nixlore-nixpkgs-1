From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: withCryptsetup = false fails with missing libfido2
Date: Sun, 15 Jun 2025 15:16:19 +0000
Message-ID: <416992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416992
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

systemd's configure script is not being appropriately told that it can do without libfido2 and so goes looking for it (or Nixpkgs is wrong in thinking that systemd can do without libfido2) when `withCryptsetup = false` is set.

### Steps to reproduce

Nixpkgs version: https://releases.nixos.org/nixpkgs/nixpkgs-25.11pre812139.8207ad0d501d/nixexprs.tar.xz

Derivation (less scaffolding):

```
pkgs.systemd.override {
    withCryptsetup = false;
    withHomed = false;
    withRepart = false;
};
```

(`withHomed` and `withRepart` both demand `withCryptsetup = true`, so they have to also be disabled)


### Expected behaviour

The build succeeds

### Screenshots

_No response_

### Relevant log output

```console
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5 --libdir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/lib --libexecdir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/libexec --bindir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/bin --sbindir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/sbin --includedir=/nix/store/3r62i46wnqqk0p6b9dyksswy8li06fk3-systemd-257.5-dev/include --mandir=/nix/store/80axvrfhp3p09916w1mnvs0vqmi246c5-systemd-257.5-man/share/man --infodir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/share/info --localedir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=release -Dtime-epoch=1734643670 -Dversion-tag=257.5 -Dmode=release -Dtty-gid=3 -Ddebug-shell=/nix/store/1q9lw4r2mbap8rsr8cja46nap6wvrw2p-bash-interactive-5.2p37/bin/bash -Dpamconfdir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/etc/pam.d -Dshellprofiledir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/etc/profile.d -Dkmod-path=/nix/store/qvyvscqgr6vyqvmjdgxqa521myv5db0p-kmod-31/bin/kmod -Dsplit-bin=false -Ddbuspolicydir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/share/dbus-1/system.d -Ddbussessionservicedir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/share/dbus-1/services -Ddbussystemservicedir=/nix/store/nvxafi16k68309nx5v835x8f3sdd7any-systemd-257.5/share/dbus-1/system-services -Dpkgconfiglibdir=/nix/store/3r62i46wnqqk0p6b9dyksswy8li06fk3-systemd-257.5-dev/lib/pkgconfig -Dpkgconfigdatadir=/nix/store/3r62i46wnqqk0p6b9dyksswy8li06fk3-systemd-257.5-dev/share/pkgconfig -Dloadkeys-path=/nix/store/9r81a64smasyz3j7x3ah684hyzivmplx-kbd-2.7.1/bin/loadkeys -Dsetfont-path=/nix/store/9r81a64smasyz3j7x3ah684hyzivmplx-kbd-2.7.1/bin/setfont -Dsbat-distro=nixos -Dsbat-distro-summary=NixOS -Dsbat-distro-url=https://nixos.org/ -Dsbat-distro-pkgname=systemd -Dsbat-distro-version=257.5 -Dsystem-uid-max=999 -Dsystem-gid-max=999 -Dsysvinit-path= -Dsysvrcnd-path= -Dsulogin-path=/nix/store/675r4l9rpmaxdanw0i48z4n7gzchngv7-util-linux-minimal-2.41-login/bin/sulogin -Dnologin-path=/nix/store/675r4l9rpmaxdanw0i48z4n7gzchngv7-util-linux-minimal-2.41-login/bin/nologin -Dmount-path=/nix/store/agpxymqp96k4bksyz3bbzr5y8jgykf4p-util-linux-minimal-2.41-mount/bin/mount -Dumount-path=/nix/store/agpxymqp96k4bksyz3bbzr5y8jgykf4p-util-linux-minimal-2.41-mount/bin/umount -Dsshconfdir= -Dsshdconfdir=no -Dtests=false -Dglib=disabled -Ddbus=disabled -Dbzip2=enabled -Dlz4=enabled -Dxz=enabled -Dzstd=enabled -Dzlib=enabled -Dnss-mymachines=enabled -Dnss-resolve=enabled -Dnss-myhostname=true -Dnss-systemd=true -Dlibcryptsetup=disabled -Dlibcryptsetup-plugins=disabled -Dp11kit=disabled -Dlibfido2=enabled -Dopenssl=enabled -Dpwquality=enabled -Dpasswdqc=disabled -Dremote=enabled -Dmicrohttpd=enabled -Dpam=enabled -Dacl=enabled -Daudit=enabled -Dapparmor=enabled -Dgcrypt=enabled -Dimportd=enabled -Dhomed=disabled -Dpolkit=enabled -Delfutils=enabled -Dlibcurl=enabled -Dlibidn=disabled -Dlibidn2=enabled -Dlibiptc=enabled -Drepart=disabled -Dsysupdate=enabled -Dseccomp=enabled -Dselinux=disabled -Dtpm2=enabled -Dpcre2=enabled -Dbpf-framework=enabled -Dbootloader=enabled -Dukify=disabled -Dkmod=enabled -Dqrencode=enabled -Dvmspawn=enabled -Dlibarchive=enabled -Dxenctrl=disabled -Dgnutls=disabled -Dxkbcommon=disabled -Dman=enabled -Danalyze=true -Dlogind=true -Dlocaled=true -Dhostnamed=true -Dmachined=true -Dnetworkd=true -Doomd=true -Dportabled=true -Dhwdb=true -Dtimedated=true -Dtimesyncd=true -Duserdb=true -Dcoredump=true -Dfirstboot=true -Dresolve=true -Dsysusers=true -Defi=true -Dutmp=true -Dlog-trace=false -Dkernel-install=false -Dquotacheck=false -Dldconfig=false -Dinstall-sysconfdir=false -Dcreate-log-dirs=false -Dsmack=true -Db_pie=true -Dntp-servers=0.nixos.pool.ntp.org\ 1.nixos.pool.ntp.org\ 2.nixos.pool.ntp.org\ 3.nixos.pool.ntp.org
The Meson build system
Version: 1.7.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: systemd
Project version: 257.5
C compiler for the host machine: gcc (gcc 14.2.1 "gcc (GCC) 14.2.1 20250322")
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program tools/git-setup.sh found: YES (/build/source/tools/git-setup.sh)
meson.build:210: DEPRECATION: configuration_data.set10 with number. The `set10` method should only be used with booleans
meson.build:216: DEPRECATION: configuration_data.set10 with number. The `set10` method should only be used with booleans
Program tools/meson-build.sh found: YES (/build/source/tools/meson-build.sh)
C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
C++ linker for the host machine: g++ ld.bfd 2.44
Compiler for C supports arguments -Wno-missing-field-initializers: YES 
Compiler for C supports arguments -Wno-unknown-warning-option: NO 
Compiler for C supports arguments -Wno-unused-parameter: YES 
Compiler for C supports arguments -Wno-nonnull-compare: YES 
Compiler for C supports arguments -Warray-bounds: YES 
Compiler for C supports arguments -Warray-bounds=2: YES 
Compiler for C supports arguments -Wdate-time: YES 
Compiler for C supports arguments -Wendif-labels: YES 
Compiler for C supports arguments -Werror=format=2: YES 
Compiler for C supports arguments -Werror=format-signedness: YES 
Compiler for C supports arguments -Werror=implicit-function-declaration: YES 
Compiler for C supports arguments -Werror=implicit-int: YES 
Compiler for C supports arguments -Werror=incompatible-pointer-types: YES 
Compiler for C supports arguments -Werror=int-conversion: YES 
Compiler for C supports arguments -Werror=missing-declarations: YES 
Compiler for C supports arguments -Werror=missing-prototypes: YES 
Compiler for C supports arguments -Werror=overflow: YES 
Compiler for C supports arguments -Werror=override-init: YES 
Compiler for C supports arguments -Werror=return-type: YES 
Compiler for C supports arguments -Werror=shift-count-overflow: YES 
Compiler for C supports arguments -Werror=shift-overflow=2: YES 
Compiler for C supports arguments -Werror=strict-flex-arrays: YES 
Compiler for C supports arguments -Werror=undef: YES 
Compiler for C supports arguments -Wfloat-equal: YES 
Compiler for C supports arguments -Wimplicit-fallthrough=5: YES 
Compiler for C supports arguments -Winit-self: YES 
Compiler for C supports arguments -Wlogical-op: YES 
Compiler for C supports arguments -Wmissing-include-dirs: YES 
Compiler for C supports arguments -Wmissing-noreturn: YES 
Compiler for C supports arguments -Wnested-externs: YES 
Compiler for C supports arguments -Wold-style-definition: YES 
Compiler for C supports arguments -Wpointer-arith: YES 
Compiler for C supports arguments -Wredundant-decls: YES 
Compiler for C supports arguments -Wshadow: YES 
Compiler for C supports arguments -Wstrict-aliasing=2: YES 
Compiler for C supports arguments -Wstrict-prototypes: YES 
Compiler for C supports arguments -Wsuggest-attribute=noreturn: YES 
Compiler for C supports arguments -Wunterminated-string-initialization: NO 
Compiler for C supports arguments -Wunused-function: YES 
Compiler for C supports arguments -Wwrite-strings: YES 
Compiler for C supports arguments -Wzero-length-bounds: YES 
Compiler for C supports arguments -Wno-error=#warnings: NO 
Compiler for C supports arguments -Wno-string-plus-int: NO 
Compiler for C supports arguments -fdiagnostics-show-option: YES 
Compiler for C supports arguments -fno-common: YES 
Compiler for C supports arguments -fstack-protector: YES 
Compiler for C supports arguments -fstack-protector-strong: YES 
Compiler for C supports arguments -fstrict-flex-arrays=3: YES 
Compiler for C supports arguments --param=ssp-buffer-size=4: YES 
Compiler for C supports arguments -Wno-maybe-uninitialized: YES 
Compiler for C supports arguments -Wno-unused-result: YES 
Compiler for C supports arguments -ftrivial-auto-var-init=zero: YES 
Compiler for C supports link arguments -fstack-protector: YES 
Compiler for C supports arguments -fno-strict-aliasing: YES 
Compiler for C supports arguments -fstrict-flex-arrays=1: YES 
Compiler for C supports arguments -fvisibility=hidden: YES 
Compiler for C supports arguments -ffunction-sections: YES 
Compiler for C supports arguments -fdata-sections: YES 
Compiler for C supports link arguments -Wl,--fatal-warnings: YES 
Compiler for C supports link arguments -Wl,-z,now: YES 
Compiler for C supports link arguments -Wl,-z,relro: YES 
Compiler for C supports link arguments -Wl,--warn-common: YES 
Compiler for C supports link arguments -Wl,--gc-sections: YES 
Compiler for C supports arguments -Wzero-length-bounds: YES (cached)
Checking if "-Werror=shadow with local shadowing" compiles: YES 
Compiler for C++ supports arguments -Wno-missing-field-initializers: YES 
Compiler for C++ supports arguments -Wno-unknown-warning-option: NO 
Compiler for C++ supports arguments -Wno-unused-parameter: YES 
Compiler for C++ supports arguments -Wno-nonnull-compare: YES 
Compiler for C supports arguments -Wstringop-truncation: YES 
Checking for size of "dev_t" : 8 
Checking for size of "ino_t" : 8 
Checking for size of "rlim_t" : 8 
Checking for size of "time_t" : 8 
Checking for size of "typeof(((struct timex *)0)->freq)" : 8 
Computing int of "LONG_MAX" : 9223372036854775807
Checking for size of "char16_t" : 2 
Checking for size of "char32_t" : 4 
Checking for size of "struct mount_attr" : 32 
Checking for size of "struct statx" : 256 
Checking for size of "struct dirent64" : 280 
Checking for size of "struct sched_attr" : -1 
Checking for function "secure_getenv" : YES 
Checking for function "__secure_getenv" : NO 
Checking for function "memfd_create" : YES 
Checking for function "gettid" : YES 
Checking for function "fchmodat2" : NO 
Checking for function "pivot_root" : NO 
Checking for function "ioprio_get" : NO 
Checking for function "ioprio_set" : NO 
Checking for function "sched_setattr" : NO 
Checking for function "name_to_handle_at" : YES 
Checking for function "setns" : YES 
Checking for function "renameat2" : YES 
Checking for function "kcmp" : NO 
Checking for function "keyctl" : NO 
Checking for function "copy_file_range" : YES 
Checking for function "bpf" : NO 
Checking for function "statx" : YES 
Checking for function "explicit_bzero" : YES 
Checking for function "reallocarray" : YES 
Checking for function "set_mempolicy" : NO 
Checking for function "get_mempolicy" : NO 
Checking for function "pidfd_send_signal" : YES 
Checking for function "pidfd_open" : YES 
Checking for function "rt_sigqueueinfo" : NO 
Checking for function "rt_tgsigqueueinfo" : NO 
Checking for function "mallinfo" : YES 
Checking for function "mallinfo2" : YES 
Checking for function "execveat" : YES 
Checking for function "close_range" : YES 
Checking for function "epoll_pwait2" : YES 
Checking for function "mount_setattr" : YES 
Checking for function "move_mount" : YES 
Checking for function "open_tree" : YES 
Checking for function "fsopen" : YES 
Checking for function "fsconfig" : YES 
Checking for function "fsmount" : YES 
Checking for function "getdents64" : YES 
Checking for function "pidfd_spawn" : YES 
Checking for function "getrandom" : YES 
Program awk found: YES (/nix/store/fcyn0dqszgfysiasdmkv1jh3syncajay-gawk-5.3.2/bin/awk)
Program diff found: YES (/nix/store/7h0sard22wnbz0jyz07w8y9y0fcs795r-diffutils-3.12/bin/diff)
Program echo found: YES (/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/echo)
Program env found: YES (/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/env)
Program find found: YES (/nix/store/7y59hzi3svdj1xjddjn2k7km96pifcyl-findutils-4.10.0/bin/find)
Program getent found: YES (/nix/store/j2v7jjnczkj7ra7jsgq6kv3242a1l52x-getent-glibc-2.40-66/bin/getent)
Program git found: NO
Program gperf found: YES (/nix/store/afqdwdijrg60icc12vxsab5npcvxnz80-gperf-3.1/bin/gperf)
Program id found: YES (/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/id)
Program ln found: YES (/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/ln)
Program rsync found: NO
Program sed found: YES (/nix/store/clbb2cvigynr235ab5zgi18dyavznlk2-gnused-4.9/bin/sed)
Program sh found: YES (/nix/store/1q9lw4r2mbap8rsr8cja46nap6wvrw2p-bash-interactive-5.2p37/bin/sh)
Program stat found: YES (/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/stat)
Program quotaon /usr/sbin/quotaon /sbin/quotaon found: NO
Program quotacheck /usr/sbin/quotacheck /sbin/quotacheck found: NO
Message: Using /nix/store/qvyvscqgr6vyqvmjdgxqa521myv5db0p-kmod-31/bin/kmod for kmod
Program kexec found: YES (/nix/store/4f7ssdb8qgaajl4pr1s1p77r51qsrb8y-kexec-tools-2.0.29/bin/kexec)
Message: Using /nix/store/675r4l9rpmaxdanw0i48z4n7gzchngv7-util-linux-minimal-2.41-login/bin/sulogin for sulogin
Message: Using /nix/store/agpxymqp96k4bksyz3bbzr5y8jgykf4p-util-linux-minimal-2.41-mount/bin/mount for mount
Message: Using /nix/store/agpxymqp96k4bksyz3bbzr5y8jgykf4p-util-linux-minimal-2.41-mount/bin/umount for umount
Message: Using /nix/store/9r81a64smasyz3j7x3ah684hyzivmplx-kbd-2.7.1/bin/loadkeys for loadkeys
Message: Using /nix/store/9r81a64smasyz3j7x3ah684hyzivmplx-kbd-2.7.1/bin/setfont for setfont
Message: Using /nix/store/675r4l9rpmaxdanw0i48z4n7gzchngv7-util-linux-minimal-2.41-login/bin/nologin for nologin
Message: gperf len type is size_t
Has header "sys/capability.h" : YES 
Has header "crypt.h" : YES 
Has header "linux/ioprio.h" : YES 
Has header "linux/memfd.h" : YES 
Has header "linux/time_types.h" : YES 
Has header "sys/auxv.h" : YES 
Has header "sys/sdt.h" : NO 
Has header "threads.h" : YES 
Has header "valgrind/memcheck.h" : NO 
Has header "valgrind/valgrind.h" : NO 
meson.build:918: WARNING: 
The local group with the GID 65534 does not match the configured group name "nobody" of the nobody group (its name is nogroup).
Your build will result in an group table setup that is incompatible with the local system.
Run-time dependency threads found: YES
Library rt found: YES
Library m found: YES
Library dl found: YES
Found pkg-config: YES (/nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libcrypt found: YES 4.4.38
Run-time dependency libcap found: YES 2.75
Checking if "libatomic" links: YES 
Checking for function "crypt_ra" with dependency libcrypt: YES 
Checking for function "crypt_preferred_method" with dependency libcrypt: YES 
Checking for function "crypt_gensalt_ra" with dependency libcrypt: YES 
Run-time dependency libbpf found: YES 1.5.0
Program clang found: YES 19.1.7 19.1.7 (/nix/store/fmysfy9gl5d59yir4fksi29wz10maljg-clang-wrapper-19.1.7/bin/clang)
Program bpftool found: YES 7.5.0 7.5.0 (/nix/store/0mw8kyhpdkrwvdhv45kcsxkfzl7pwynk-bpftools-6.12.7/bin/bpftool)
Run-time dependency mount found: YES 2.41.0
Run-time dependency fdisk found: YES 2.41.0
Run-time dependency pwquality found: YES 1.4.5
Run-time dependency libseccomp found: YES 2.6.0
Dependency libselinux skipped: feature selinux disabled
Run-time dependency libapparmor found: YES 4.1.0
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency polkit-gobject-1 found: NO (tried pkgconfig and cmake)
Run-time dependency libacl found: YES 2.3.2
Run-time dependency audit found: YES 4.0.3
Run-time dependency blkid found: YES 2.41.0
Checking for function "blkid_probe_set_hint" with dependency blkid: YES 
Run-time dependency libkmod found: YES 31
Dependency xencontrol skipped: feature xenctrl disabled
Run-time dependency pam found: YES 1.6.1
Run-time dependency pam_misc found: YES 1.6.1
Run-time dependency libmicrohttpd found: YES 1.0.1
Dependency libcryptsetup skipped: feature libcryptsetup disabled
Run-time dependency libcurl found: YES 8.13.0
Run-time dependency libidn2 found: YES 2.3.8
Run-time dependency libiptc found: YES 1.8.11
Run-time dependency libqrencode found: YES 4.1.1
Run-time dependency libgcrypt found: YES 1.10.3
Run-time dependency gpg-error found: YES 1.51
Dependency gnutls skipped: feature gnutls disabled
Run-time dependency openssl found: YES 3.4.1
Dependency p11-kit-1 skipped: feature p11kit disabled
Run-time dependency libfido2 found: NO (tried pkgconfig)

meson.build:1403:11: ERROR: Dependency "libfido2" not found, tried pkgconfig
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8-200.fc41.x86_64, Fedora Linux, 41 (KDE Plasma), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/home/sam/.nix-defexpr/channels/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416992
