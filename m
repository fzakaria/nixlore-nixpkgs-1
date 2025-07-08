From: "HawksDarris" <HawksDarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wemeet: Crash on wayland when camera activated
Date: Tue, 08 Jul 2025 12:04:57 +0000
Message-ID: <421983.c3048650737@nixpkgs.nixlore.dev>
In-Reply-To: <421983@nixpkgs.nixlore.dev>
References: <421983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421983#issuecomment-3048650737
X-GitHub-Login: HawksDarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added some logs to the original post, but the only thing I can see is the segmentation fault. 

A thousand lines of an strace output: 
```
76004 execve("/home/sour/.nix-profile/bin/wemeet-xwayland", ["wemeet-xwayland"], 0x7ffdcb585428 /* 90 vars */) = 0
76004 brk(NULL)                         = 0x392e000
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0a2a6bb000
76004 access("/etc/ld-nix.so.preload", R_OK) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/etc/sane-libs/glibc-hwcaps/x86-64-v3/", 0x7fff3f1cef90, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/etc/sane-libs/glibc-hwcaps/x86-64-v2/", 0x7fff3f1cef90, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/etc/sane-libs/", {st_mode=S_IFDIR|0555, st_size=24576, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/", 0x7fff3f1cef90, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/", 0x7fff3f1cef90, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=15688, ...}) = 0
76004 mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0a2a6b6000
76004 mmap(0x7f0a2a6b7000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f0a2a6b7000
76004 mmap(0x7f0a2a6b8000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0a2a6b8000
76004 mmap(0x7f0a2a6b9000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0a2a6b9000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/etc/sane-libs/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\246\2\0\0\0\0\0"..., 832) = 832
76004 pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=2400672, ...}) = 0
76004 pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
76004 mmap(NULL, 2133464, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0a2a400000
76004 mmap(0x7f0a2a428000, 1568768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f0a2a428000
76004 mmap(0x7f0a2a5a7000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a7000) = 0x7f0a2a5a7000
76004 mmap(0x7f0a2a5f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f5000) = 0x7f0a2a5f6000
76004 mmap(0x7f0a2a5fc000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0a2a5fc000
76004 close(3)                          = 0
76004 mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0a2a6b3000
76004 arch_prctl(ARCH_SET_FS, 0x7f0a2a6b3740) = 0
76004 set_tid_address(0x7f0a2a6b3a10)   = 76004
76004 set_robust_list(0x7f0a2a6b3a20, 24) = 0
76004 rseq(0x7f0a2a6b4060, 0x20, 0, 0x53053053) = 0
76004 mprotect(0x7f0a2a5f6000, 16384, PROT_READ) = 0
76004 mprotect(0x7f0a2a6b9000, 4096, PROT_READ) = 0
76004 mprotect(0x4dc000, 8192, PROT_READ) = 0
76004 mprotect(0x7f0a2a6f8000, 8192, PROT_READ) = 0
76004 prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
76004 openat(AT_FDCWD, "/dev/tty", O_RDWR|O_NONBLOCK) = 3
76004 close(3)                          = 0
76004 getrandom("\xc3\xe5\xb4\x10\x3d\x19\x3b\x86", 8, GRND_NONBLOCK) = 8
76004 brk(NULL)                         = 0x392e000
76004 brk(0x394f000)                    = 0x394f000
76004 openat(AT_FDCWD, "/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
76004 fstat(3, {st_mode=S_IFREG|0444, st_size=3066064, ...}) = 0
76004 mmap(NULL, 3066064, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7f0a2a000000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/gconv/gconv-modules.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/gconv/gconv-modules", O_RDONLY|O_CLOEXEC) = 3
76004 fstat(3, {st_mode=S_IFREG|0444, st_size=3916, ...}) = 0
76004 read(3, "# GNU libc iconv configuration.\n"..., 4096) = 3916
76004 read(3, "", 4096)                 = 0
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/gconv/gconv-modules.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
76004 fstat(3, {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
76004 getdents64(3, 0x3933710 /* 3 entries */, 32768) = 96
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/gconv/gconv-modules.d/gconv-modules-extra.conf", O_RDONLY|O_CLOEXEC) = 4
76004 fstat(4, {st_mode=S_IFREG|0444, st_size=53974, ...}) = 0
76004 read(4, "# GNU libc iconv configuration.\n"..., 4096) = 4096
76004 read(4, "B1002//\tJUS_I.B1.002//\nmodule\tJU"..., 4096) = 4096
76004 read(4, "59-5//\nalias\tISO_8859-5//\t\tISO-8"..., 4096) = 4096
76004 read(4, "59-16//\t\tINTERNAL\t\tISO8859-16\t1\n"..., 4096) = 4096
76004 read(4, "-SE-A\t1\nmodule\tINTERNAL\t\tEBCDIC-"..., 4096) = 4096
76004 read(4, "97\t\t1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tcos"..., 4096) = 4096
76004 read(4, "1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tcost\nal"..., 4096) = 4096
76004 brk(0x3970000)                    = 0x3970000
76004 read(4, "6//\t\tIBM1046//\nalias\tCP1046//\t\tI"..., 4096) = 4096
76004 read(4, "\tto\t\t\tmodule\t\tcost\nalias\tRUSCII/"..., 4096) = 4096
76004 read(4, "03//\nmodule\tCSN_369103//\t\tINTERN"..., 4096) = 4096
76004 read(4, "\tmodule\t\tcost\nalias\tISO-IR-8-1//"..., 4096) = 4096
76004 read(4, "IBM1156\t\t1\n\n#\tfrom\t\t\tto\t\t\tmodule"..., 4096) = 4096
76004 read(4, "\t\tIBM1166//\nalias\tCP1166//\t\tIBM1"..., 4096) = 4096
76004 read(4, "alias\tROMAN9//\t\tHP-ROMAN9//\nalia"..., 4096) = 726
76004 read(4, "", 4096)                 = 0
76004 close(4)                          = 0
76004 getdents64(3, 0x3933710 /* 0 entries */, 32768) = 0
76004 close(3)                          = 0
76004 futex(0x7f0a2a5fb72c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
76004 getuid()                          = 1000
76004 getgid()                          = 100
76004 geteuid()                         = 1000
76004 getegid()                         = 100
76004 rt_sigprocmask(SIG_BLOCK, NULL, [], 8) = 0
76004 rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
76004 rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
76004 rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
76004 rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 rt_sigaction(SIGTSTP, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
76004 rt_sigaction(SIGTSTP, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 rt_sigaction(SIGTTIN, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=0}, 8) = 0
76004 rt_sigaction(SIGTTIN, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 rt_sigaction(SIGTTOU, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=0}, 8) = 0
76004 rt_sigaction(SIGTTOU, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 rt_sigprocmask(SIG_BLOCK, NULL, [], 8) = 0
76004 rt_sigaction(SIGQUIT, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 uname({sysname="Linux", nodename="nixos", ...}) = 0
76004 newfstatat(AT_FDCWD, "/home/sour", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
76004 newfstatat(AT_FDCWD, ".", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
76004 newfstatat(AT_FDCWD, "/home", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
76004 newfstatat(AT_FDCWD, "/home/sour", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
76004 getpid()                          = 76004
76004 getppid()                         = 76001
76004 getpid()                          = 76004
76004 getppid()                         = 76001
76004 getpid()                          = 76004
76004 getppid()                         = 76001
76004 getpgrp()                         = 76001
76004 ioctl(2, TIOCGPGRP, [76001])      = 0
76004 rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 prlimit64(0, RLIMIT_NPROC, NULL, {rlim_cur=126792, rlim_max=126792}) = 0
76004 brk(0x3991000)                    = 0x3991000
76004 rt_sigprocmask(SIG_BLOCK, NULL, [], 8) = 0
76004 openat(AT_FDCWD, "/home/sour/.nix-profile/bin/wemeet-xwayland", O_RDONLY) = 3
76004 newfstatat(AT_FDCWD, "/home/sour/.nix-profile/bin/wemeet-xwayland", {st_mode=S_IFREG|0555, st_size=4054, ...}, 0) = 0
76004 ioctl(3, TCGETS, 0x7fff3f1cfb70)  = -1 ENOTTY (Inappropriate ioctl for device)
76004 lseek(3, 0, SEEK_CUR)             = 0
76004 read(3, "#! /nix/store/00zrahbb32nzawrmv9"..., 80) = 80
76004 lseek(3, 0, SEEK_SET)             = 0
76004 prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
76004 fcntl(255, F_GETFD)               = -1 EBADF (Bad file descriptor)
76004 dup2(3, 255)                      = 255
76004 close(3)                          = 0
76004 fcntl(255, F_SETFD, FD_CLOEXEC)   = 0
76004 fcntl(255, F_GETFL)               = 0x8000 (flags O_RDONLY|O_LARGEFILE)
76004 fstat(255, {st_mode=S_IFREG|0555, st_size=4054, ...}) = 0
76004 lseek(255, 0, SEEK_CUR)           = 0
76004 read(255, "#! /nix/store/00zrahbb32nzawrmv9"..., 4054) = 4054
76004 rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f0a2a4419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f0a2a4419c0}, 8) = 0
76004 execve("/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/bin/wemeetapp", ["/nix/store/wipayg69pahldxx1m9544"...], 0x397d9d0 /* 94 vars */) = 0
76004 brk(NULL)                         = 0x32192000
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2ab25000
76004 openat(AT_FDCWD, "/nix/store/hw1wapwzjawmvfym5f3qa9p3lzda4ijz-libwemeetwrap-0-unstable-2023-12-14/lib/libwemeetwrap.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=16504, ...}) = 0
76004 mmap(NULL, 16480, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2ab20000
76004 mmap(0x7f0d2ab21000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f0d2ab21000
76004 mmap(0x7f0d2ab22000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2ab22000
76004 mmap(0x7f0d2ab23000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2ab23000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/fw0kfi6jgbz6kw9fiprfm5c0ph6hdxjp-wemeet-wayland-screenshare-0-unstable-2025-05-31/lib/wemeet/libhook.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=205520, ...}) = 0
76004 mmap(NULL, 188944, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2aaf1000
76004 mmap(0x7f0d2aaf7000, 143360, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7f0d2aaf7000
76004 mmap(0x7f0d2ab1a000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x29000) = 0x7f0d2ab1a000
76004 mmap(0x7f0d2ab1e000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2c000) = 0x7f0d2ab1e000
76004 close(3)                          = 0
76004 access("/etc/ld-nix.so.preload", R_OK) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/lib/glibc-hwcaps/x86-64-v3/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/lib/glibc-hwcaps/x86-64-v2/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/lib/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/lib/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/translations/glibc-hwcaps/x86-64-v3/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/translations/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/translations/glibc-hwcaps/x86-64-v2/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/translations/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/translations/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/translations/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/glibc-hwcaps/x86-64-v3/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/glibc-hwcaps/x86-64-v2/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/glibc-hwcaps/x86-64-v3/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/glibc-hwcaps/x86-64-v2/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/glibc-hwcaps/x86-64-v3/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/glibc-hwcaps/x86-64-v2/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/", {st_mode=S_IFDIR|0555, st_size=12288, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/glibc-hwcaps/x86-64-v3/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/glibc-hwcaps/x86-64-v2/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
76004 openat(AT_FDCWD, "/etc/sane-libs/glibc-hwcaps/x86-64-v3/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/etc/sane-libs/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/glibc-hwcaps/x86-64-v2/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/etc/sane-libs/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/etc/sane-libs/", {st_mode=S_IFDIR|0555, st_size=24576, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/glibc-hwcaps/x86-64-v3/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/glibc-hwcaps/x86-64-v2/libwemeet.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e5f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libwemeet.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260p\36\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=5602816, ...}) = 0
76004 mmap(NULL, 9797120, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d2a199000
76004 mmap(0x7f0d2a200000, 7699968, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d2a200000
76004 munmap(0x7f0d2a199000, 421888)    = 0
76004 munmap(0x7f0d2a958000, 1674752)   = 0
76004 mprotect(0x7f0d2a627000, 2240512, PROT_NONE) = 0
76004 mmap(0x7f0d2a826000, 147456, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x426000) = 0x7f0d2a826000
76004 mmap(0x7f0d2a84a000, 1105920, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x44a000) = 0x7f0d2a84a000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libdesktop_common.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libdesktop_common.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libdesktop_common.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libdesktop_common.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libdesktop_common.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libdesktop_common.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0 \253\5\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1015728, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2aaef000
76004 mmap(NULL, 5210032, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d29d08000
76004 mmap(0x7f0d29e00000, 3112880, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d29e00000
76004 munmap(0x7f0d29d08000, 1015808)   = 0
76004 munmap(0x7f0d2a0f8000, 1081264)   = 0
76004 mprotect(0x7f0d29eb7000, 2117632, PROT_NONE) = 0
76004 mmap(0x7f0d2a0b7000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xb7000) = 0x7f0d2a0b7000
76004 mmap(0x7f0d2a0bc000, 245760, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xbc000) = 0x7f0d2a0bc000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libwemeet_base.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libwemeet_base.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libwemeet_base.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libwemeet_base.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libwemeet_base.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libwemeet_base.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300\240'\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=14308488, ...}) = 0
76004 mmap(NULL, 18535560, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d28c52000
76004 mmap(0x7f0d28e00000, 16438408, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d28e00000
76004 munmap(0x7f0d28c52000, 1761280)   = 0
76004 munmap(0x7f0d29dae000, 332936)    = 0
76004 mprotect(0x7f0d29a0f000, 2392064, PROT_NONE) = 0
76004 mmap(0x7f0d29c0e000, 266240, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc0e000) = 0x7f0d29c0e000
76004 mmap(0x7f0d29c4f000, 30328, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d29c4f000
76004 mmap(0x7f0d29c57000, 1404928, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc4f000) = 0x7f0d29c57000
76004 mprotect(0x7ffd9692f000, 4096, PROT_READ|PROT_WRITE|PROT_EXEC|PROT_GROWSDOWN) = 0
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e590, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e590, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e590, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e590, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e590, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e590, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=15688, ...}) = 0
76004 mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2aaea000
76004 mmap(0x7f0d2aaeb000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f0d2aaeb000
76004 mmap(0x7f0d2aaec000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2aaec000
76004 mmap(0x7f0d2aaed000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2aaed000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=3164136, ...}) = 0
76004 mmap(NULL, 2560064, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d28a00000
76004 mmap(0x7f0d28aa5000, 1232896, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa5000) = 0x7f0d28aa5000
76004 mmap(0x7f0d28bd2000, 581632, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d2000) = 0x7f0d28bd2000
76004 mmap(0x7f0d28c60000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x25f000) = 0x7f0d28c60000
76004 mmap(0x7f0d28c6e000, 12352, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d28c6e000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1029128, ...}) = 0
76004 mmap(NULL, 946200, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2aa02000
76004 mmap(0x7f0d2aa12000, 507904, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000) = 0x7f0d2aa12000
76004 mmap(0x7f0d2aa8e000, 368640, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8c000) = 0x7f0d2aa8e000
76004 mmap(0x7f0d2aae8000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe5000) = 0x7f0d2aae8000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0444, st_size=201064, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2aa00000
76004 mmap(NULL, 184808, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a9d2000
76004 mmap(0x7f0d2a9d6000, 147456, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f0d2a9d6000
76004 mmap(0x7f0d2a9fa000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f0d2a9fa000
76004 mmap(0x7f0d2a9fe000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2c000) = 0x7f0d2a9fe000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\246\2\0\0\0\0\0"..., 832) = 832
76004 pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=2400672, ...}) = 0
76004 pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
76004 mmap(NULL, 2133464, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d28600000
76004 mmap(0x7f0d28628000, 1568768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f0d28628000
76004 mmap(0x7f0d287a7000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a7000) = 0x7f0d287a7000
76004 mmap(0x7f0d287f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f5000) = 0x7f0d287f6000
76004 mmap(0x7f0d287fc000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d287fc000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libssl.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libssl.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libssl.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libssl.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libssl.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib/glibc-hwcaps/x86-64-v3/libssl.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e4f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib/glibc-hwcaps/x86-64-v2/libssl.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e4f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib/libssl.so.3", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1261360, ...}) = 0
76004 mmap(NULL, 1095664, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d28cf4000
76004 mmap(0x7f0d28d19000, 704512, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x25000) = 0x7f0d28d19000
76004 mmap(0x7f0d28dc5000, 180224, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xd1000) = 0x7f0d28dc5000
76004 mmap(0x7f0d28df1000, 61440, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xfd000) = 0x7f0d28df1000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=6610200, ...}) = 0
76004 mmap(NULL, 5932752, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d28000000
76004 mmap(0x7f0d280cd000, 3600384, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xcd000) = 0x7f0d280cd000
76004 mmap(0x7f0d2843c000, 1056768, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x43c000) = 0x7f0d2843c000
76004 mmap(0x7f0d2853e000, 425984, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x53e000) = 0x7f0d2853e000
76004 mmap(0x7f0d285a6000, 9936, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d285a6000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/v624b9y01w39zjsr4d56xqlilcs8scyg-libpulseaudio-17.0/lib/glibc-hwcaps/x86-64-v3/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/v624b9y01w39zjsr4d56xqlilcs8scyg-libpulseaudio-17.0/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e4b0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/v624b9y01w39zjsr4d56xqlilcs8scyg-libpulseaudio-17.0/lib/glibc-hwcaps/x86-64-v2/libpulse.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/v624b9y01w39zjsr4d56xqlilcs8scyg-libpulseaudio-17.0/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e4b0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/v624b9y01w39zjsr4d56xqlilcs8scyg-libpulseaudio-17.0/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=400728, ...}) = 0
76004 mmap(NULL, 340040, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a97e000
76004 mmap(0x7f0d2a98c000, 204800, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe000) = 0x7f0d2a98c000
76004 mmap(0x7f0d2a9be000, 69632, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x40000) = 0x7f0d2a9be000
76004 mmap(0x7f0d2a9cf000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x50000) = 0x7f0d2a9cf000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/byx7ahs386pskh8d5sdkrkpscfz9yyjp-openssl-3.4.1/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/v624b9y01w39zjsr4d56xqlilcs8scyg-libpulseaudio-17.0/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=16536, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2a97c000
76004 mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a977000
76004 mmap(0x7f0d2a978000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f0d2a978000
76004 mmap(0x7f0d2a979000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2a979000
76004 mmap(0x7f0d2a97a000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2a97a000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/glibc-hwcaps/x86-64-v3/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e470, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/glibc-hwcaps/x86-64-v2/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e470, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=2565872, ...}) = 0
76004 mmap(NULL, 2098504, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d27c00000
76004 mmap(0x7f0d27c44000, 1249280, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x44000) = 0x7f0d27c44000
76004 mmap(0x7f0d27d75000, 520192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x175000) = 0x7f0d27d75000
76004 mmap(0x7f0d27df4000, 45056, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f4000) = 0x7f0d27df4000
76004 mmap(0x7f0d27dff000, 5448, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d27dff000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libgobject-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libgobject-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libgobject-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libgobject-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libgobject-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=485112, ...}) = 0
76004 mmap(NULL, 412712, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a19b000
76004 mmap(0x7f0d2a1ab000, 229376, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000) = 0x7f0d2a1ab000
76004 mmap(0x7f0d2a1e3000, 102400, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x48000) = 0x7f0d2a1e3000
76004 mmap(0x7f0d2a1fc000, 16384, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x60000) = 0x7f0d2a1fc000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1612712, ...}) = 0
76004 mmap(NULL, 1434216, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d288a1000
76004 mmap(0x7f0d288c4000, 692224, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x23000) = 0x7f0d288c4000
76004 mmap(0x7f0d2896d000, 589824, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xcc000) = 0x7f0d2896d000
76004 mmap(0x7f0d289fd000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15c000) = 0x7f0d289fd000
76004 mmap(0x7f0d289ff000, 616, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d289ff000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libportal.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libportal.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libportal.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libportal.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libportal.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libportal.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/5vbgfzcfrd56i74c52g4xfmflkjw7l0j-libportal-0.9.1/lib/glibc-hwcaps/x86-64-v3/libportal.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/5vbgfzcfrd56i74c52g4xfmflkjw7l0j-libportal-0.9.1/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e410, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/5vbgfzcfrd56i74c52g4xfmflkjw7l0j-libportal-0.9.1/lib/glibc-hwcaps/x86-64-v2/libportal.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/5vbgfzcfrd56i74c52g4xfmflkjw7l0j-libportal-0.9.1/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e410, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/5vbgfzcfrd56i74c52g4xfmflkjw7l0j-libportal-0.9.1/lib/libportal.so.1", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=210120, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2a975000
76004 mmap(NULL, 180928, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a16e000
76004 mmap(0x7f0d2a176000, 98304, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8000) = 0x7f0d2a176000
76004 mmap(0x7f0d2a18e000, 40960, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x20000) = 0x7f0d2a18e000
76004 mmap(0x7f0d2a198000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x29000) = 0x7f0d2a198000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/5vbgfzcfrd56i74c52g4xfmflkjw7l0j-libportal-0.9.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/glibc-hwcaps/x86-64-v3/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e3f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/glibc-hwcaps/x86-64-v2/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e3f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/d6ypqd3ngl2dh9g38yvzdkrr7qm5l6sa-libXrender-0.9.12/lib/glibc-hwcaps/x86-64-v3/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/d6ypqd3ngl2dh9g38yvzdkrr7qm5l6sa-libXrender-0.9.12/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e3f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/d6ypqd3ngl2dh9g38yvzdkrr7qm5l6sa-libXrender-0.9.12/lib/glibc-hwcaps/x86-64-v2/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/d6ypqd3ngl2dh9g38yvzdkrr7qm5l6sa-libXrender-0.9.12/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e3f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/d6ypqd3ngl2dh9g38yvzdkrr7qm5l6sa-libXrender-0.9.12/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/d6ypqd3ngl2dh9g38yvzdkrr7qm5l6sa-libXrender-0.9.12/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
76004 openat(AT_FDCWD, "/nix/store/1sr7pgyyvbargrj0zmq7dihdpghwgkzx-pipewire-1.4.5/lib/glibc-hwcaps/x86-64-v3/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/1sr7pgyyvbargrj0zmq7dihdpghwgkzx-pipewire-1.4.5/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e3f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/1sr7pgyyvbargrj0zmq7dihdpghwgkzx-pipewire-1.4.5/lib/glibc-hwcaps/x86-64-v2/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/1sr7pgyyvbargrj0zmq7dihdpghwgkzx-pipewire-1.4.5/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e3f0, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/1sr7pgyyvbargrj0zmq7dihdpghwgkzx-pipewire-1.4.5/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1078032, ...}) = 0
76004 mmap(NULL, 1010496, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d27f09000
76004 mmap(0x7f0d27f2b000, 655360, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7f0d27f2b000
76004 mmap(0x7f0d27fcb000, 122880, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc2000) = 0x7f0d27fcb000
76004 mmap(0x7f0d27fe9000, 90112, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xdf000) = 0x7f0d27fe9000
76004 mmap(0x7f0d27fff000, 2880, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d27fff000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/5vbgfzcfrd56i74c52g4xfmflkjw7l0j-libportal-0.9.1/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1470408, ...}) = 0
76004 mmap(NULL, 1367400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d27ab2000
76004 mmap(0x7f0d27ad0000, 630784, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1e000) = 0x7f0d27ad0000
76004 mmap(0x7f0d27b6a000, 585728, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xb8000) = 0x7f0d27b6a000
76004 mmap(0x7f0d27bf9000, 28672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x146000) = 0x7f0d27bf9000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libXrandr.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libXrandr.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libXrandr.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libXrandr.so.2", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=53776, ...}) = 0
76004 mmap(NULL, 49576, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a968000
76004 mmap(0x7f0d2a96a000, 28672, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2a96a000
76004 mmap(0x7f0d2a971000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9000) = 0x7f0d2a971000
76004 mmap(0x7f0d2a973000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0x7f0d2a973000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/5vbgfzcfrd56i74c52g4xfmflkjw7l0j-libportal-0.9.1/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/d6ypqd3ngl2dh9g38yvzdkrr7qm5l6sa-libXrender-0.9.12/lib/libXrender.so.1", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=48664, ...}) = 0
76004 mmap(NULL, 45712, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a95c000
76004 mmap(0x7f0d2a95e000, 28672, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2a95e000
76004 mmap(0x7f0d2a965000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9000) = 0x7f0d2a965000
76004 mmap(0x7f0d2a966000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9000) = 0x7f0d2a966000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libXext.so.6", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=94400, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2a95a000
76004 mmap(NULL, 84248, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a159000
76004 mmap(0x7f0d2a15d000, 49152, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f0d2a15d000
76004 mmap(0x7f0d2a169000, 12288, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000) = 0x7f0d2a169000
76004 mmap(0x7f0d2a16c000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x12000) = 0x7f0d2a16c000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libwemeet_app_sdk.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libwemeet_app_sdk.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libwemeet_app_sdk.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libwemeet_app_sdk.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libwemeet_app_sdk.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libwemeet_app_sdk.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20\245/\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=27262024, ...}) = 0
76004 mmap(NULL, 31460424, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d25cb1000
76004 mmap(0x7f0d25e00000, 29363272, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d25e00000
76004 munmap(0x7f0d25cb1000, 1372160)   = 0
76004 munmap(0x7f0d27a01000, 724040)    = 0
76004 mprotect(0x7f0d27637000, 2486272, PROT_NONE) = 0
76004 mmap(0x7f0d27836000, 385024, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1836000) = 0x7f0d27836000
76004 mmap(0x7f0d27894000, 4440, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d27894000
76004 mmap(0x7f0d27896000, 1486848, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1895000) = 0x7f0d27896000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libwemeet_qt.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libwemeet_qt.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libwemeet_qt.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libwemeet_qt.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libwemeet_qt.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libwemeet_qt.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0p\322\5\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1675032, ...}) = 0
76004 mmap(NULL, 5865240, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d25868000
76004 mmap(0x7f0d25a00000, 3768088, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d25a00000
76004 munmap(0x7f0d25868000, 1671168)   = 0
76004 munmap(0x7f0d25d98000, 425752)    = 0
76004 mprotect(0x7f0d25b63000, 2142208, PROT_NONE) = 0
76004 mmap(0x7f0d25d63000, 45056, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x163000) = 0x7f0d25d63000
76004 mmap(0x7f0d25d6e000, 172032, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x16f000) = 0x7f0d25d6e000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libwemeet_migration.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libwemeet_migration.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libwemeet_migration.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libwemeet_migration.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libwemeet_migration.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libwemeet_migration.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\360G\30\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=7092504, ...}) = 0
76004 mmap(NULL, 11282712, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d24f3d000
76004 mmap(0x7f0d25000000, 9185560, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d25000000
76004 munmap(0x7f0d24f3d000, 798720)    = 0
76004 munmap(0x7f0d258c3000, 1296664)   = 0
76004 mprotect(0x7f0d255e6000, 2277376, PROT_NONE) = 0
76004 mmap(0x7f0d257e5000, 184320, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5e5000) = 0x7f0d257e5000
76004 mmap(0x7f0d25812000, 724992, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x613000) = 0x7f0d25812000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libwemeet_app_components.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libwemeet_app_components.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libwemeet_app_components.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libwemeet_app_components.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libwemeet_app_components.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libwemeet_app_components.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0p\366\36\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=11414104, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2a958000
76004 mmap(NULL, 15608408, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d2411d000
76004 mmap(0x7f0d24200000, 13511256, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d24200000
76004 munmap(0x7f0d2411d000, 929792)    = 0
76004 munmap(0x7f0d24ee3000, 1165912)   = 0
76004 mprotect(0x7f0d24ba3000, 2256896, PROT_NONE) = 0
76004 mmap(0x7f0d24da2000, 159744, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9a2000) = 0x7f0d24da2000
76004 mmap(0x7f0d24dc9000, 960, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d24dc9000
76004 mmap(0x7f0d24dca000, 1150976, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9ca000) = 0x7f0d24dca000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5X11Extras.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5X11Extras.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5X11Extras.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5X11Extras.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5X11Extras.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5X11Extras.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\30\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=22856, ...}) = 0
76004 mmap(NULL, 4217160, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d23dfa000
76004 mmap(0x7f0d23e00000, 2120008, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d23e00000
76004 munmap(0x7f0d23dfa000, 24576)     = 0
76004 munmap(0x7f0d24006000, 2070856)   = 0
76004 mprotect(0x7f0d23e03000, 2105344, PROT_NONE) = 0
76004 mmap(0x7f0d24003000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7f0d24003000
76004 mmap(0x7f0d24005000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7f0d24005000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5DBus.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5DBus.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5DBus.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5DBus.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5DBus.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5DBus.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0`U\1\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=564360, ...}) = 0
76004 mmap(NULL, 4758664, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d23976000
76004 mmap(0x7f0d23a00000, 2661512, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d23a00000
76004 munmap(0x7f0d23976000, 565248)    = 0
76004 munmap(0x7f0d23c8a000, 1531016)   = 0
76004 mprotect(0x7f0d23a7e000, 2109440, PROT_NONE) = 0
76004 mmap(0x7f0d23c7d000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7d000) = 0x7f0d23c7d000
76004 mmap(0x7f0d23c80000, 696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d23c80000
76004 mmap(0x7f0d23c81000, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x81000) = 0x7f0d23c81000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5WebEngineWidgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5WebEngineWidgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5WebEngineWidgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5WebEngineWidgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5WebEngineWidgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5WebEngineWidgets.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\343\1\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=342488, ...}) = 0
76004 mmap(NULL, 4536792, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d235ac000
76004 mmap(0x7f0d23600000, 2439640, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d23600000
76004 munmap(0x7f0d235ac000, 344064)    = 0
76004 munmap(0x7f0d23854000, 1751512)   = 0
76004 mprotect(0x7f0d23643000, 2109440, PROT_NONE) = 0
76004 mmap(0x7f0d23842000, 16384, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x42000) = 0x7f0d23842000
76004 mmap(0x7f0d23846000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x46000) = 0x7f0d23846000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5Svg.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5Svg.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5Svg.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5Svg.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5Svg.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5Svg.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\240\240\1\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=384888, ...}) = 0
76004 mmap(NULL, 4575096, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d231a3000
76004 mmap(0x7f0d23200000, 2477944, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d23200000
76004 munmap(0x7f0d231a3000, 380928)    = 0
76004 munmap(0x7f0d2345d000, 1716088)   = 0
76004 mprotect(0x7f0d23250000, 2109440, PROT_NONE) = 0
76004 mmap(0x7f0d23450000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x50000) = 0x7f0d23450000
76004 mmap(0x7f0d23453000, 40960, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x54000) = 0x7f0d23453000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib/glibc-hwcaps/x86-64-v3/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e250, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib/glibc-hwcaps/x86-64-v2/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e250, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib/libwayland-egl.so.1", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=15448, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2a157000
76004 mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d2a152000
76004 mmap(0x7f0d2a153000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f0d2a153000
76004 mmap(0x7f0d2a154000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2a154000
76004 mmap(0x7f0d2a155000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f0d2a155000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib/glibc-hwcaps/x86-64-v3/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd9692e230, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib/glibc-hwcaps/x86-64-v2/libGL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 newfstatat(AT_FDCWD, "/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd9692e230, 0) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib/libGL.so.1", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=740448, ...}) = 0
76004 mmap(NULL, 579704, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f0d28813000
76004 mmap(0x7f0d2885c000, 131072, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x49000) = 0x7f0d2885c000
76004 mmap(0x7f0d2887c000, 86016, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x69000) = 0x7f0d2887c000
76004 mmap(0x7f0d28891000, 61440, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7d000) = 0x7f0d28891000
76004 mmap(0x7f0d288a0000, 2168, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d288a0000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libqt_ui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libqt_ui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libqt_ui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libqt_ui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libqt_ui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libqt_ui_framework.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0000\317\r\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=3045552, ...}) = 0
76004 mmap(NULL, 7235760, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d22b19000
76004 mmap(0x7f0d22c00000, 5138608, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d22c00000
76004 munmap(0x7f0d22b19000, 946176)    = 0
76004 munmap(0x7f0d230e7000, 1149104)   = 0
76004 mprotect(0x7f0d22e6b000, 2199552, PROT_NONE) = 0
76004 mmap(0x7f0d2306b000, 102400, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x26b000) = 0x7f0d2306b000
76004 mmap(0x7f0d23084000, 405504, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x285000) = 0x7f0d23084000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libui_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libui_framework.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\200\312\t\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=2013480, ...}) = 0
76004 mmap(NULL, 6207784, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d22614000
76004 mmap(0x7f0d22800000, 4110632, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d22800000
76004 munmap(0x7f0d22614000, 2015232)   = 0
76004 munmap(0x7f0d22bec000, 80168)     = 0
76004 mprotect(0x7f0d2298d000, 2150400, PROT_NONE) = 0
76004 mmap(0x7f0d22b8c000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x18c000) = 0x7f0d22b8c000
76004 mmap(0x7f0d22b9a000, 335872, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x19a000) = 0x7f0d22b9a000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libwemeet_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libwemeet_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libwemeet_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libwemeet_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libwemeet_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libwemeet_util.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0000\372\2\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=515424, ...}) = 0
76004 mmap(NULL, 4709728, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d22382000
76004 mmap(0x7f0d22400000, 2612576, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d22400000
76004 munmap(0x7f0d22382000, 516096)    = 0
76004 munmap(0x7f0d2267e000, 1580384)   = 0
76004 mprotect(0x7f0d2245f000, 2113536, PROT_NONE) = 0
76004 mmap(0x7f0d2265f000, 16384, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5f000) = 0x7f0d2265f000
76004 mmap(0x7f0d22663000, 110592, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x63000) = 0x7f0d22663000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libqt_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libqt_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libqt_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libqt_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libqt_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libqt_uikit.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\337\22\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=4144712, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2a150000
76004 mmap(NULL, 8339016, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d21c0c000
76004 mmap(0x7f0d21e00000, 6241864, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d21e00000
76004 munmap(0x7f0d21c0c000, 2048000)   = 0
76004 munmap(0x7f0d223f4000, 48712)     = 0
76004 mprotect(0x7f0d22149000, 2224128, PROT_NONE) = 0
76004 mmap(0x7f0d22349000, 126976, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x349000) = 0x7f0d22349000
76004 mmap(0x7f0d22368000, 573440, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x368000) = 0x7f0d22368000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libqt_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libqt_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libqt_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libqt_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libqt_util.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libqt_util.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\240\224\2\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=621576, ...}) = 0
76004 mmap(NULL, 4815880, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d21968000
76004 mmap(0x7f0d21a00000, 2718728, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d21a00000
76004 munmap(0x7f0d21968000, 622592)    = 0
76004 munmap(0x7f0d21c98000, 1473544)   = 0
76004 mprotect(0x7f0d21a80000, 2113536, PROT_NONE) = 0
76004 mmap(0x7f0d21c80000, 16384, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x80000) = 0x7f0d21c80000
76004 mmap(0x7f0d21c84000, 81920, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x84000) = 0x7f0d21c84000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libqt_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libqt_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libqt_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libqt_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libqt_framework.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libqt_framework.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\200\335\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=187944, ...}) = 0
76004 mmap(NULL, 4378152, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d215d3000
76004 mmap(0x7f0d21600000, 2281000, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d21600000
76004 munmap(0x7f0d215d3000, 184320)    = 0
76004 munmap(0x7f0d2182d000, 1912360)   = 0
76004 mprotect(0x7f0d21625000, 2105344, PROT_NONE) = 0
76004 mmap(0x7f0d21825000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x25000) = 0x7f0d21825000
76004 mmap(0x7f0d21827000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f0d21827000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libnxui_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libnxui_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libnxui_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libnxui_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libnxui_uikit.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libnxui_uikit.so", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20\266\4\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1442232, ...}) = 0
76004 mmap(NULL, 5636536, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d2109f000
76004 mmap(0x7f0d21200000, 3539384, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d21200000
76004 munmap(0x7f0d2109f000, 1445888)   = 0
76004 munmap(0x7f0d21561000, 647608)    = 0
76004 mprotect(0x7f0d21332000, 2191360, PROT_NONE) = 0
76004 mmap(0x7f0d21532000, 94208, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x132000) = 0x7f0d21532000
76004 mmap(0x7f0d21549000, 98304, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x149000) = 0x7f0d21549000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5WebEngineCore.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5WebEngineCore.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5WebEngineCore.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5WebEngineCore.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5WebEngineCore.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5WebEngineCore.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\375\243\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=130215120, ...}) = 0
76004 mmap(NULL, 136432848, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d18fe3000
76004 mmap(0x7f0d19000000, 134335696, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d19000000
76004 munmap(0x7f0d18fe3000, 118784)    = 0
76004 munmap(0x7f0d2101d000, 1977552)   = 0
76004 mprotect(0x7f0d2073a000, 9056256, PROT_NONE) = 0
76004 mmap(0x7f0d2093a000, 4935680, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x773a000) = 0x7f0d2093a000
76004 mmap(0x7f0d20def000, 2021288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d20def000
76004 mmap(0x7f0d20fdd000, 262144, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7bef000) = 0x7f0d20fdd000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5WebChannel.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5WebChannel.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5WebChannel.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5WebChannel.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5WebChannel.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5WebChannel.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0P\226\0\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=166616, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2a14e000
76004 mmap(NULL, 4360920, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d18bd7000
76004 mmap(0x7f0d18c00000, 2263768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d18c00000
76004 munmap(0x7f0d18bd7000, 167936)    = 0
76004 munmap(0x7f0d18e29000, 1927896)   = 0
76004 mprotect(0x7f0d18c23000, 2105344, PROT_NONE) = 0
76004 mmap(0x7f0d18e23000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x23000) = 0x7f0d18e23000
76004 mmap(0x7f0d18e25000, 16384, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x25000) = 0x7f0d18e25000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5Positioning.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5Positioning.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5Positioning.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5Positioning.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5Positioning.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5Positioning.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20d\1\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=610712, ...}) = 0
76004 mmap(NULL, 4800920, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d1876b000
76004 mmap(0x7f0d18800000, 2703768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d18800000
76004 munmap(0x7f0d1876b000, 610304)    = 0
76004 munmap(0x7f0d18a95000, 1483160)   = 0
76004 mprotect(0x7f0d18888000, 2105344, PROT_NONE) = 0
76004 mmap(0x7f0d18a87000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x87000) = 0x7f0d18a87000
76004 mmap(0x7f0d18a8a000, 45056, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8b000) = 0x7f0d18a8a000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5Quick.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5Quick.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5Quick.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5Quick.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5Quick.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5Quick.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0P\313\21\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=5727376, ...}) = 0
76004 mmap(NULL, 9921680, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d17e89000
76004 mmap(0x7f0d18000000, 7824528, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d18000000
76004 munmap(0x7f0d17e89000, 1536000)   = 0
76004 munmap(0x7f0d18777000, 558224)    = 0
76004 mprotect(0x7f0d184e4000, 2285568, PROT_NONE) = 0
76004 mmap(0x7f0d186e4000, 184320, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4e4000) = 0x7f0d186e4000
76004 mmap(0x7f0d18711000, 3544, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d18711000
76004 mmap(0x7f0d18712000, 413696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x512000) = 0x7f0d18712000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5QmlModels.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5QmlModels.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5QmlModels.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5QmlModels.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5QmlModels.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5QmlModels.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0P\253\1\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=573992, ...}) = 0
76004 mmap(NULL, 4764200, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d17b74000
76004 mmap(0x7f0d17c00000, 2667048, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d17c00000
76004 munmap(0x7f0d17b74000, 573440)    = 0
76004 munmap(0x7f0d17e8c000, 1520168)   = 0
76004 mprotect(0x7f0d17c7e000, 2113536, PROT_NONE) = 0
76004 mmap(0x7f0d17e7d000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7d000) = 0x7f0d17e7d000
76004 mmap(0x7f0d17e82000, 40960, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x83000) = 0x7f0d17e82000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5Qml.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5Qml.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5Qml.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5Qml.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5Qml.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5Qml.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\360;\n\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=5140448, ...}) = 0
76004 mmap(NULL, 9342944, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d17317000
76004 mmap(0x7f0d17400000, 7245792, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d17400000
76004 munmap(0x7f0d17317000, 954368)    = 0
76004 munmap(0x7f0d17ae9000, 1142752)   = 0
76004 mprotect(0x7f0d17891000, 2220032, PROT_NONE) = 0
76004 mmap(0x7f0d17a90000, 114688, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x490000) = 0x7f0d17a90000
76004 mmap(0x7f0d17aac000, 10736, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d17aac000
76004 mmap(0x7f0d17aaf000, 237568, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4ad000) = 0x7f0d17aaf000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5PrintSupport.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5PrintSupport.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5PrintSupport.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5PrintSupport.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5PrintSupport.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5PrintSupport.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\340)\2\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=432584, ...}) = 0
76004 mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0d2a14c000
76004 mmap(NULL, 4626888, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d16f96000
76004 mmap(0x7f0d17000000, 2529736, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d17000000
76004 munmap(0x7f0d16f96000, 434176)    = 0
76004 munmap(0x7f0d1726a000, 1661384)   = 0
76004 mprotect(0x7f0d17059000, 2113536, PROT_NONE) = 0
76004 mmap(0x7f0d17258000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x58000) = 0x7f0d17258000
76004 mmap(0x7f0d1725d000, 53248, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5d000) = 0x7f0d1725d000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5Network.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5Network.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5Network.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5Network.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5Network.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5Network.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0p\342\3\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=1752256, ...}) = 0
76004 mmap(NULL, 5950656, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d16a53000
76004 mmap(0x7f0d16c00000, 3853504, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d16c00000
76004 munmap(0x7f0d16a53000, 1757184)   = 0
76004 munmap(0x7f0d16fad000, 339136)    = 0
76004 mprotect(0x7f0d16d8b000, 2134016, PROT_NONE) = 0
76004 mmap(0x7f0d16f8b000, 32768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x18b000) = 0x7f0d16f8b000
76004 mmap(0x7f0d16f93000, 1448, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f0d16f93000
76004 mmap(0x7f0d16f94000, 102400, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x193000) = 0x7f0d16f94000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5Widgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5Widgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5Widgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5Widgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5Widgets.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5Widgets.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\220\355\25\0\0\0\0\0"..., 832) = 832
76004 fstat(3, {st_mode=S_IFREG|0555, st_size=7267016, ...}) = 0
76004 mmap(NULL, 11461320, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f0d16111000
76004 mmap(0x7f0d16200000, 9364168, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f0d16200000
76004 munmap(0x7f0d16111000, 978944)    = 0
76004 munmap(0x7f0d16aef000, 1114824)   = 0
76004 mprotect(0x7f0d1683b000, 2301952, PROT_NONE) = 0
76004 mmap(0x7f0d16a3a000, 208896, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x63a000) = 0x7f0d16a3a000
76004 mmap(0x7f0d16a6d000, 532480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x66d000) = 0x7f0d16a6d000
76004 close(3)                          = 0
76004 openat(AT_FDCWD, "/nix/store/dsyfksqh9yymcp3j8d72yw6j960n7wpv-libXext-1.3.6/lib/libQt5Gui.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/rsdpkxwk36fdgm8gbq91rx4cqzl6adyj-libXdamage-1.1.6/lib/libQt5Gui.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/vhq4bnb1bnj8np140md08mbxz51an0h2-opencv-4.11.0/lib/libQt5Gui.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/22da37glz0r7vs536nj9n6h56kh1lr7m-libXrandr-1.5.4/lib/libQt5Gui.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/etc/sane-libs/libQt5Gui.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
76004 openat(AT_FDCWD, "/nix/store/wipayg69pahldxx1m95443yvryf6scd9-wemeet-3.19.2.400/app/wemeet/lib/libQt5Gui.so.5", O_RDONLY|O_CLOEXEC) = 3
76004 read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\3001\16\0\0\0\0\0"..., 832) = 832
```
