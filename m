From: "hashcube-dev" <hashcube-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: Steam Update Stops on x86_64-linux
Date: Thu, 10 Jul 2025 15:56:09 +0000
Message-ID: <424083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424083
X-GitHub-Login: hashcube-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Steam begins to update, but does not continue after downloading `107,744 of 261,983 KB`

### Steps to reproduce

1. Set `programs.steam.enable` to true
2. Run Steam
3. No dialogue box appears, but if run in a terminal, it shows update progress

### Expected behaviour

Steam will be updated properly

### Screenshots

_No response_

### Relevant log output
```console
Output from strace steam %U:

execve("/run/current-system/sw/bin/steam", ["steam", "%U"], 0x7fffb166f308 /* 90 vars */) = 0
brk(NULL)                               = 0x29a11000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fa7372e5000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc50a45070, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc50a45070, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(4, {st_mode=S_IFREG|0555, st_size=15688, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7fa7372e0000
mmap(0x7fa7372e1000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x1000) = 0x7fa7372e1000
mmap(0x7fa7372e2000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x2000) = 0x7fa7372e2000
mmap(0x7fa7372e3000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x2000) = 0x7fa7372e3000
close(4)                                = 0
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\246\2\0\0\0\0\0"..., 832) = 832
pread64(4, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
fstat(4, {st_mode=S_IFREG|0555, st_size=2400672, ...}) = 0
pread64(4, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
mmap(NULL, 2133464, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7fa737000000
mmap(0x7fa737028000, 1568768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x28000) = 0x7fa737028000
mmap(0x7fa7371a7000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x1a7000) = 0x7fa7371a7000
mmap(0x7fa7371f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x1f5000) = 0x7fa7371f6000
mmap(0x7fa7371fc000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fa7371fc000
close(4)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fa7372dd000
arch_prctl(ARCH_SET_FS, 0x7fa7372dd740) = 0
set_tid_address(0x7fa7372dda10)         = 223039
set_robust_list(0x7fa7372dda20, 24)     = 0
rseq(0x7fa7372de060, 0x20, 0, 0x53053053) = 0
mprotect(0x7fa7371f6000, 16384, PROT_READ) = 0
mprotect(0x7fa7372e3000, 4096, PROT_READ) = 0
mprotect(0x4dc000, 8192, PROT_READ)     = 0
mprotect(0x7fa737322000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=16384*1024, rlim_max=RLIM64_INFINITY}) = 0
openat(AT_FDCWD, "/dev/tty", O_RDWR|O_NONBLOCK) = 4
close(4)                                = 0
getrandom("\xf4\x29\xb0\x92\xda\x24\xda\xa5", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x29a11000
brk(0x29a32000)                         = 0x29a32000
openat(AT_FDCWD, "/nix/store/xn4b1ss8cqfwf7iq5ipzm9yjh7gip7vl-glibc-locales-2.40-66/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 4
fstat(4, {st_mode=S_IFREG|0444, st_size=3061520, ...}) = 0
mmap(NULL, 3061520, PROT_READ, MAP_PRIVATE, 4, 0) = 0x7fa736c00000
close(4)                                = 0
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/gconv/gconv-modules.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/gconv/gconv-modules", O_RDONLY|O_CLOEXEC) = 4
fstat(4, {st_mode=S_IFREG|0444, st_size=3916, ...}) = 0
read(4, "# GNU libc iconv configuration.\n"..., 4096) = 3916
read(4, "", 4096)                       = 0
close(4)                                = 0
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/gconv/gconv-modules.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
fstat(4, {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
getdents64(4, 0x29a15570 /* 3 entries */, 32768) = 96
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/gconv/gconv-modules.d/gconv-modules-extra.conf", O_RDONLY|O_CLOEXEC) = 5
fstat(5, {st_mode=S_IFREG|0444, st_size=53974, ...}) = 0
read(5, "# GNU libc iconv configuration.\n"..., 4096) = 4096
read(5, "B1002//\tJUS_I.B1.002//\nmodule\tJU"..., 4096) = 4096
read(5, "59-5//\nalias\tISO_8859-5//\t\tISO-8"..., 4096) = 4096
read(5, "59-16//\t\tINTERNAL\t\tISO8859-16\t1\n"..., 4096) = 4096
read(5, "-SE-A\t1\nmodule\tINTERNAL\t\tEBCDIC-"..., 4096) = 4096
read(5, "97\t\t1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tcos"..., 4096) = 4096
read(5, "1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tcost\nal"..., 4096) = 4096
read(5, "6//\t\tIBM1046//\nalias\tCP1046//\t\tI"..., 4096) = 4096
brk(0x29a53000)                         = 0x29a53000
read(5, "\tto\t\t\tmodule\t\tcost\nalias\tRUSCII/"..., 4096) = 4096
read(5, "03//\nmodule\tCSN_369103//\t\tINTERN"..., 4096) = 4096
read(5, "\tmodule\t\tcost\nalias\tISO-IR-8-1//"..., 4096) = 4096
read(5, "IBM1156\t\t1\n\n#\tfrom\t\t\tto\t\t\tmodule"..., 4096) = 4096
read(5, "\t\tIBM1166//\nalias\tCP1166//\t\tIBM1"..., 4096) = 4096
read(5, "alias\tROMAN9//\t\tHP-ROMAN9//\nalia"..., 4096) = 726
read(5, "", 4096)                       = 0
close(5)                                = 0
getdents64(4, 0x29a15570 /* 0 entries */, 32768) = 0
close(4)                                = 0
futex(0x7fa7371fb72c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
getuid()                                = 1000
getgid()                                = 100
geteuid()                               = 1000
getegid()                               = 100
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
gettimeofday({tv_sec=1752161081, tv_usec=71417}, NULL) = 0
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGTSTP, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTSTP, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGTTIN, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTTIN, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGTTOU, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTTOU, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
uname({sysname="Linux", nodename="magames-desktop", ...}) = 0
newfstatat(AT_FDCWD, "/home/magames", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, ".", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/home", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/home/magames", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
getpid()                                = 223039
getppid()                               = 223037
gettimeofday({tv_sec=1752161081, tv_usec=72333}, NULL) = 0
getpid()                                = 223039
getppid()                               = 223037
gettimeofday({tv_sec=1752161081, tv_usec=72432}, NULL) = 0
getpid()                                = 223039
getppid()                               = 223037
getpgrp()                               = 223037
ioctl(2, TIOCGPGRP, [223037])           = 0
rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
prlimit64(0, RLIMIT_NPROC, NULL, {rlim_cur=127782, rlim_max=127782}) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
openat(AT_FDCWD, "/run/current-system/sw/bin/steam", O_RDONLY) = 4
newfstatat(AT_FDCWD, "/run/current-system/sw/bin/steam", {st_mode=S_IFREG|0555, st_size=5446, ...}, 0) = 0
ioctl(4, TCGETS, 0x7ffc50a45c50)        = -1 ENOTTY (Inappropriate ioctl for device)
lseek(4, 0, SEEK_CUR)                   = 0
read(4, "#!/nix/store/00zrahbb32nzawrmv9s"..., 80) = 80
lseek(4, 0, SEEK_SET)                   = 0
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
fcntl(255, F_GETFD)                     = -1 EBADF (Bad file descriptor)
dup2(4, 255)                            = 255
close(4)                                = 0
fcntl(255, F_SETFD, FD_CLOEXEC)         = 0
fcntl(255, F_GETFL)                     = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fstat(255, {st_mode=S_IFREG|0555, st_size=5446, ...}) = 0
lseek(255, 0, SEEK_CUR)                 = 0
brk(0x29a74000)                         = 0x29a74000
read(255, "#!/nix/store/00zrahbb32nzawrmv9s"..., 5446) = 5446
openat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
fstat(4, {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
getdents64(4, 0x29a565f0 /* 10 entries */, 32768) = 264
getdents64(4, 0x29a565f0 /* 0 entries */, 32768) = 0
close(4)                                = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/bin", {st_mode=S_IFLNK|0777, st_size=8, ...}, AT_SYMLINK_NOFOLLOW) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
pipe2([4, 5], 0)                        = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
lseek(255, -4844, SEEK_CUR)             = 602
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fa7372dda10) = 223040
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
close(5)                                = 0
rt_sigprocmask(SIG_BLOCK, [INT], [], 8) = 0
read(4, "/usr/bin\n", 4096)             = 9
read(4, "", 4096)                       = 0
close(4)                                = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=223040, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 223040
wait4(-1, 0x7ffc50a43f50, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[INT]})              = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/lib", {st_mode=S_IFLNK|0777, st_size=8, ...}, AT_SYMLINK_NOFOLLOW) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
pipe2([4, 5], 0)                        = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fa7372dda10) = 223041
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
close(5)                                = 0
rt_sigprocmask(SIG_BLOCK, [INT], [], 8) = 0
read(4, "/usr/lib\n", 4096)             = 9
read(4, "", 4096)                       = 0
close(4)                                = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 223041
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=223041, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, 0x7ffc50a43d50, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[]})                 = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/lib32", {st_mode=S_IFLNK|0777, st_size=10, ...}, AT_SYMLINK_NOFOLLOW) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
pipe2([4, 5], 0)                        = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fa7372dda10) = 223042
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
close(5)                                = 0
rt_sigprocmask(SIG_BLOCK, [INT], [], 8) = 0
read(4, "/usr/lib32\n", 4096)           = 11
read(4, "", 4096)                       = 0
close(4)                                = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=223042, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 223042
wait4(-1, 0x7ffc50a43f10, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[INT]})              = 64
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/lib64", {st_mode=S_IFLNK|0777, st_size=10, ...}, AT_SYMLINK_NOFOLLOW) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
pipe2([4, 5], 0)                        = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fa7372dda10) = 223043
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
close(5)                                = 0
rt_sigprocmask(SIG_BLOCK, [INT], [], 8) = 0
read(4, "/usr/lib64\n", 4096)           = 11
read(4, "", 4096)                       = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=223043, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 223043
wait4(-1, 0x7ffc50a42e50, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[INT]})              = 0
close(4)                                = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/libexec", {st_mode=S_IFLNK|0777, st_size=12, ...}, AT_SYMLINK_NOFOLLOW) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
pipe2([4, 5], 0)                        = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fa7372dda10) = 223044
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
close(5)                                = 0
rt_sigprocmask(SIG_BLOCK, [INT], [], 8) = 0
read(4, "/usr/libexec\n", 4096)         = 13
read(4, "", 4096)                       = 0
close(4)                                = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=223044, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 223044
wait4(-1, 0x7ffc50a43ed0, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[]})                 = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/sbin", {st_mode=S_IFLNK|0777, st_size=9, ...}, AT_SYMLINK_NOFOLLOW) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
pipe2([4, 5], 0)                        = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fa7372dda10) = 223045
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
close(5)                                = 0
rt_sigprocmask(SIG_BLOCK, [INT], [], 8) = 0
read(4, "/usr/sbin\n", 4096)            = 10
read(4, "", 4096)                       = 0
close(4)                                = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=223045, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 223045
wait4(-1, 0x7ffc50a43ed0, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[]})                 = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/usr", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
read(255, "\n# loop through the entries of /"..., 5446) = 4844
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
fstat(4, {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
getdents64(4, 0x29a5e710 /* 40 entries */, 32768) = 1224
getdents64(4, 0x29a5e710 /* 0 entries */, 32768) = 0
close(4)                                = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/avahi", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/bash_completion.d", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/bluetooth", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/dbus-1", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/dhcpcd.conf", {st_mode=S_IFLNK|0777, st_size=73, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/environment", {st_mode=S_IFLNK|0777, st_size=75, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/ethertypes", {st_mode=S_IFLNK|0777, st_size=74, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/gtk-3.0", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/libnl", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/locale", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/login.defs", {st_mode=S_IFLNK|0777, st_size=72, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/mailcap", {st_mode=S_IFLNK|0777, st_size=70, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/man", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/mime.types", {st_mode=S_IFLNK|0777, st_size=73, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/mtab", {st_mode=S_IFLNK|0777, st_size=12, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/nftables", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/nginx", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/OpenCL", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/pam.d", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/pkcs11", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/pkgconfig", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/ppp", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/profile", {st_mode=S_IFLNK|0777, st_size=76, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/profile.d", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/resolvconf.conf", {st_mode=S_IFLNK|0777, st_size=81, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/rpc", {st_mode=S_IFLNK|0777, st_size=65, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/security", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/sensors3.conf", {st_mode=S_IFLNK|0777, st_size=78, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/slsh.rc", {st_mode=S_IFLNK|0777, st_size=67, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/systemd", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/tpm2-tss", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/udev", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/wildmidi", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/X11", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/xattr.conf", {st_mode=S_IFLNK|0777, st_size=69, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/mlx1fbgdfn5sgvy5dm5lkr79apw4nim0-steam-fhsenv-rootfs/etc/xdg", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/.host-etc", 0x7ffc50a458b0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/static", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/nix", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/shells", {st_mode=S_IFREG|0444, st_size=222, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/bashrc", {st_mode=S_IFREG|0444, st_size=2433, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/zshenv", 0x7ffc50a455e0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/zshrc", 0x7ffc50a455e0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/zinputrc", 0x7ffc50a455e0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/zprofile", 0x7ffc50a455e0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/passwd", {st_mode=S_IFREG|0644, st_size=4288, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/group", {st_mode=S_IFREG|0644, st_size=1017, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/shadow", {st_mode=S_IFREG|0640, st_size=1121, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/hosts", {st_mode=S_IFREG|0444, st_size=60, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/resolv.conf", {st_mode=S_IFREG|0664, st_size=136, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/nsswitch.conf", {st_mode=S_IFREG|0444, st_size=268, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/profiles", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/sudoers", {st_mode=S_IFREG|0440, st_size=348, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/sudoers.d", 0x7ffc50a455e0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=3592, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/zoneinfo", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/machine-id", {st_mode=S_IFREG|0444, st_size=33, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/os-release", {st_mode=S_IFREG|0444, st_size=573, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/fonts", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/alsa", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/asound.conf", 0x7ffc50a455e0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/ssl/certs", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/ca-certificates", 0x7ffc50a455e0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/etc/pki", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/dconf", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
fstat(4, {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
getdents64(4, 0x29a6adf0 /* 20 entries */, 32768) = 496
getdents64(4, 0x29a6adf0 /* 0 entries */, 32768) = 0
close(4)                                = 0
newfstatat(AT_FDCWD, "/bin", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/boot", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/dev", {st_mode=S_IFDIR|0755, st_size=3920, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/home", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/lib", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/lib64", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/lost+found", {st_mode=S_IFDIR|0700, st_size=16384, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/opt", {st_mode=S_IFDIR|0711, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/proc", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
newfstatat(AT_FDCWD, "/root", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/run", {st_mode=S_IFDIR|0755, st_size=880, ...}, 0) = 0
newfstatat(AT_FDCWD, "/srv", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/sys", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
newfstatat(AT_FDCWD, "/tmp", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=32768, ...}, 0) = 0
newfstatat(AT_FDCWD, "/usr", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
newfstatat(AT_FDCWD, "/var", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
pipe2([4, 5], 0)                        = 0
fcntl(5, F_GETPIPE_SZ)                  = 65536
write(5, "unix:path=/run/user/1000/bus\n", 29) = 29
close(5)                                = 0
fcntl(0, F_GETFD)                       = 0
fcntl(0, F_DUPFD, 10)                   = 10
fcntl(0, F_GETFD)                       = 0
fcntl(10, F_SETFD, FD_CLOEXEC)          = 0
dup2(4, 0)                              = 0
close(4)                                = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
ioctl(0, TCGETS, 0x7ffc50a456f0)        = -1 ENOTTY (Inappropriate ioctl for device)
lseek(0, 0, SEEK_CUR)                   = -1 ESPIPE (Illegal seek)
read(0, "u", 1)                         = 1
read(0, "n", 1)                         = 1
read(0, "i", 1)                         = 1
read(0, "x", 1)                         = 1
read(0, ":", 1)                         = 1
read(0, "p", 1)                         = 1
read(0, "a", 1)                         = 1
read(0, "t", 1)                         = 1
read(0, "h", 1)                         = 1
read(0, "=", 1)                         = 1
read(0, "/", 1)                         = 1
read(0, "r", 1)                         = 1
read(0, "u", 1)                         = 1
read(0, "n", 1)                         = 1
read(0, "/", 1)                         = 1
read(0, "u", 1)                         = 1
read(0, "s", 1)                         = 1
read(0, "e", 1)                         = 1
read(0, "r", 1)                         = 1
read(0, "/", 1)                         = 1
read(0, "1", 1)                         = 1
read(0, "0", 1)                         = 1
read(0, "0", 1)                         = 1
read(0, "0", 1)                         = 1
read(0, "/", 1)                         = 1
read(0, "b", 1)                         = 1
read(0, "u", 1)                         = 1
read(0, "s", 1)                         = 1
read(0, "\n", 1)                        = 1
dup2(10, 0)                             = 0
fcntl(10, F_GETFD)                      = 0x1 (flags FD_CLOEXEC)
close(10)                               = 0
pipe2([4, 5], 0)                        = 0
fcntl(5, F_GETPIPE_SZ)                  = 65536
write(5, "path=/run/user/1000/bus\n", 24) = 24
close(5)                                = 0
fcntl(0, F_GETFD)                       = 0
fcntl(0, F_DUPFD, 10)                   = 10
fcntl(0, F_GETFD)                       = 0
fcntl(10, F_SETFD, FD_CLOEXEC)          = 0
dup2(4, 0)                              = 0
close(4)                                = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
ioctl(0, TCGETS, 0x7ffc50a45270)        = -1 ENOTTY (Inappropriate ioctl for device)
lseek(0, 0, SEEK_CUR)                   = -1 ESPIPE (Illegal seek)
read(0, "p", 1)                         = 1
read(0, "a", 1)                         = 1
read(0, "t", 1)                         = 1
read(0, "h", 1)                         = 1
read(0, "=", 1)                         = 1
read(0, "/", 1)                         = 1
read(0, "r", 1)                         = 1
read(0, "u", 1)                         = 1
read(0, "n", 1)                         = 1
read(0, "/", 1)                         = 1
read(0, "u", 1)                         = 1
read(0, "s", 1)                         = 1
read(0, "e", 1)                         = 1
read(0, "r", 1)                         = 1
read(0, "/", 1)                         = 1
read(0, "1", 1)                         = 1
read(0, "0", 1)                         = 1
read(0, "0", 1)                         = 1
read(0, "0", 1)                         = 1
read(0, "/", 1)                         = 1
read(0, "b", 1)                         = 1
read(0, "u", 1)                         = 1
read(0, "s", 1)                         = 1
read(0, "\n", 1)                        = 1
dup2(10, 0)                             = 0
fcntl(10, F_GETFD)                      = 0x1 (flags FD_CLOEXEC)
close(10)                               = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
pipe2([4, 5], 0)                        = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
lseek(255, -18, SEEK_CUR)               = 5428
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fa7372dda10) = 223046
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
close(5)                                = 0
rt_sigprocmask(SIG_BLOCK, [INT], [], 8) = 0
read(4, "/home/magames\n", 4096)        = 14
read(4, "", 4096)                       = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=223046, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 223046
wait4(-1, 0x7ffc50a43590, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[INT]})              = 0
close(4)                                = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=0x449870, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
brk(0x29a96000)                         = 0x29a96000
brk(0x29a94000)                         = 0x29a94000
read(255, "exec \"${cmd[@]}\"\n\n", 5446) = 18
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fa7370419c0}, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, {sa_handler=0x44cb90, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fa7370419c0}, 8) = 0
lseek(255, -1, SEEK_CUR)                = 5445
execve("/nix/store/r79rzryqz4b10rsav388lxpcsm5264i6-bubblewrap-0.11.0/bin/bwrap", ["/nix/store/r79rzryqz4b10rsav388l"..., "--dev-bind", "/dev", "/dev", "--proc", "/proc", "--chdir", "/home/magames", "--die-with-parent", "--ro-bind", "/nix", "/nix", "--tmpfs", "/tmp", "--tmpfs", "/nix/store/q4wq65gl3r8fy746v9bbw"..., "--tmpfs", "/etc", "--symlink", "/etc/ld.so.conf", "/nix/store/q4wq65gl3r8fy746v9bbw"..., "--symlink", "/etc/ld.so.cache", "/nix/store/q4wq65gl3r8fy746v9bbw"..., "--ro-bind", "/nix/store/q4wq65gl3r8fy746v9bbw"..., "/nix/store/q4wq65gl3r8fy746v9bbw"..., "--remount-ro", "/nix/store/q4wq65gl3r8fy746v9bbw"..., "--symlink", "/nix/store/6wzcyb05zy21k4fm0nn8m"..., "/init", ...], 0x29a65880 /* 90 vars */) = 0
brk(NULL)                               = 0x3035d000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f9aed794000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/g103fy0sby240xx5zp2hi6yvfsh7xgq8-libcap-2.75-lib/lib/glibc-hwcaps/x86-64-v3/libselinux.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/g103fy0sby240xx5zp2hi6yvfsh7xgq8-libcap-2.75-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd242aa660, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/g103fy0sby240xx5zp2hi6yvfsh7xgq8-libcap-2.75-lib/lib/glibc-hwcaps/x86-64-v2/libselinux.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/g103fy0sby240xx5zp2hi6yvfsh7xgq8-libcap-2.75-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd242aa660, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/g103fy0sby240xx5zp2hi6yvfsh7xgq8-libcap-2.75-lib/lib/libselinux.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/g103fy0sby240xx5zp2hi6yvfsh7xgq8-libcap-2.75-lib/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/9ix7qqbh3vi1y0zzidgvl6xmw49c4a0c-libselinux-3.8.1/lib/glibc-hwcaps/x86-64-v3/libselinux.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9ix7qqbh3vi1y0zzidgvl6xmw49c4a0c-libselinux-3.8.1/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd242aa660, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9ix7qqbh3vi1y0zzidgvl6xmw49c4a0c-libselinux-3.8.1/lib/glibc-hwcaps/x86-64-v2/libselinux.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9ix7qqbh3vi1y0zzidgvl6xmw49c4a0c-libselinux-3.8.1/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd242aa660, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9ix7qqbh3vi1y0zzidgvl6xmw49c4a0c-libselinux-3.8.1/lib/libselinux.so.1", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(4, {st_mode=S_IFREG|0555, st_size=239392, ...}) = 0
mmap(NULL, 218832, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f9aed75e000
mmap(0x7f9aed766000, 139264, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x8000) = 0x7f9aed766000
mmap(0x7f9aed788000, 32768, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x2a000) = 0x7f9aed788000
mmap(0x7f9aed790000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x31000) = 0x7f9aed790000
mmap(0x7f9aed792000, 5840, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f9aed792000
close(4)                                = 0
openat(AT_FDCWD, "/nix/store/g103fy0sby240xx5zp2hi6yvfsh7xgq8-libcap-2.75-lib/lib/libcap.so.2", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300\200\0\0\0\0\0\0"..., 832) = 832
fstat(4, {st_mode=S_IFREG|0555, st_size=52664, ...}) = 0
mmap(NULL, 49224, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f9aed751000
mmap(0x7f9aed754000, 24576, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x3000) = 0x7f9aed754000
mmap(0x7f9aed75a000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x9000) = 0x7f9aed75a000
mmap(0x7f9aed75c000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xa000) = 0x7f9aed75c000
close(4)                                = 0
openat(AT_FDCWD, "/nix/store/g103fy0sby240xx5zp2hi6yvfsh7xgq8-libcap-2.75-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9ix7qqbh3vi1y0zzidgvl6xmw49c4a0c-libselinux-3.8.1/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd242aa620, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd242aa620, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\246\2\0\0\0\0\0"..., 832) = 832
pread64(4, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
fstat(4, {st_mode=S_IFREG|0555, st_size=2400672, ...}) = 0
pread64(4, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
mmap(NULL, 2133464, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f9aed400000
mmap(0x7f9aed428000, 1568768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x28000) = 0x7f9aed428000
mmap(0x7f9aed5a7000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x1a7000) = 0x7f9aed5a7000
mmap(0x7f9aed5f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x1f5000) = 0x7f9aed5f6000
mmap(0x7f9aed5fc000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f9aed5fc000
close(4)                                = 0
openat(AT_FDCWD, "/nix/store/hqb180lba3mik6agk0dn2s4hhq9y32bh-pcre2-10.44/lib/glibc-hwcaps/x86-64-v3/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hqb180lba3mik6agk0dn2s4hhq9y32bh-pcre2-10.44/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd242aa600, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hqb180lba3mik6agk0dn2s4hhq9y32bh-pcre2-10.44/lib/glibc-hwcaps/x86-64-v2/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hqb180lba3mik6agk0dn2s4hhq9y32bh-pcre2-10.44/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd242aa600, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hqb180lba3mik6agk0dn2s4hhq9y32bh-pcre2-10.44/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(4, {st_mode=S_IFREG|0555, st_size=675664, ...}) = 0
mmap(NULL, 659720, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f9aed6af000
mmap(0x7f9aed6b2000, 475136, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x3000) = 0x7f9aed6b2000
mmap(0x7f9aed726000, 167936, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x77000) = 0x7f9aed726000
mmap(0x7f9aed74f000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x9f000) = 0x7f9aed74f000
close(4)                                = 0
openat(AT_FDCWD, "/nix/store/hqb180lba3mik6agk0dn2s4hhq9y32bh-pcre2-10.44/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(4, {st_mode=S_IFREG|0555, st_size=15688, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f9aed6ad000
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f9aed6a8000
mmap(0x7f9aed6a9000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x1000) = 0x7f9aed6a9000
mmap(0x7f9aed6aa000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x2000) = 0x7f9aed6aa000
mmap(0x7f9aed6ab000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x2000) = 0x7f9aed6ab000
close(4)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f9aed6a5000
arch_prctl(ARCH_SET_FS, 0x7f9aed6a5800) = 0
set_tid_address(0x7f9aed6a5ad0)         = 223039
set_robust_list(0x7f9aed6a5ae0, 24)     = 0
rseq(0x7f9aed6a6120, 0x20, 0, 0x53053053) = 0
mprotect(0x7f9aed5f6000, 16384, PROT_READ) = 0
mprotect(0x7f9aed6ab000, 4096, PROT_READ) = 0
mprotect(0x7f9aed74f000, 4096, PROT_READ) = 0
mprotect(0x7f9aed75c000, 4096, PROT_READ) = 0
mprotect(0x7f9aed790000, 4096, PROT_READ) = 0
mprotect(0x412000, 4096, PROT_READ)     = 0
mprotect(0x7f9aed7d1000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=16384*1024, rlim_max=RLIM64_INFINITY}) = 0
prctl(PR_CAPBSET_READ, CAP_MAC_OVERRIDE) = 1
prctl(PR_CAPBSET_READ, 0x30 /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, CAP_CHECKPOINT_RESTORE) = 1
prctl(PR_CAPBSET_READ, 0x2c /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, 0x2a /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, 0x29 /* CAP_??? */) = -1 EINVAL (Invalid argument)
statfs("/sys/fs/selinux", 0x7ffd242ab410) = -1 ENOENT (No such file or directory)
statfs("/selinux", 0x7ffd242ab410)      = -1 ENOENT (No such file or directory)
getrandom("\xb5\xb1\x6b\x86\xca\x0f\xf3\x68", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x3035d000
brk(0x3037e000)                         = 0x3037e000
openat(AT_FDCWD, "/proc/filesystems", O_RDONLY|O_CLOEXEC) = 4
fstat(4, {st_mode=S_IFREG|0444, st_size=0, ...}) = 0
read(4, "nodev\tsysfs\nnodev\ttmpfs\nnodev\tbd"..., 1024) = 375
read(4, "", 1024)                       = 0
close(4)                                = 0
access("/etc/selinux/config", F_OK)     = -1 ENOENT (No such file or directory)
getuid()                                = 1000
getgid()                                = 100
geteuid()                               = 1000
capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=1<<CAP_WAKE_ALARM}) = 0
prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0)  = 0
openat(AT_FDCWD, "/proc/sys/kernel/overflowuid", O_RDONLY|O_CLOEXEC) = 4
read(4, "65534\n", 4079)                = 6
read(4, "", 4073)                       = 0
close(4)                                = 0
openat(AT_FDCWD, "/proc/sys/kernel/overflowgid", O_RDONLY|O_CLOEXEC) = 4
read(4, "65534\n", 4079)                = 6
read(4, "", 4073)                       = 0
close(4)                                = 0
ioctl(1, TCGETS, {c_iflag=ICRNL|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
ioctl(1, TCGETS, {c_iflag=ICRNL|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
ioctl(1, TCGETS, {c_iflag=ICRNL|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
fstat(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0), ...}) = 0
readlink("/proc/self/fd/1", "/dev/pts/0", 4095) = 10
newfstatat(AT_FDCWD, "/dev/pts/0", {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0), ...}, 0) = 0
getuid()                                = 1000
openat(AT_FDCWD, "/proc", O_RDONLY|O_PATH) = 4
rt_sigprocmask(SIG_BLOCK, [CHLD], NULL, 8) = 0
wait4(-1, 0x7ffd242a92e0, WNOHANG, NULL) = -1 ECHILD (No child processes)
eventfd2(0, EFD_CLOEXEC)                = 5
clone(child_stack=NULL, flags=CLONE_NEWNS|CLONE_NEWUSER|SIGCHLD) = 223047
openat(4, "223047/ns", O_RDONLY|O_PATH) = 6
newfstatat(6, "mnt", {st_mode=S_IFREG|0444, st_size=0, ...}, 0) = 0
close(6)                                = 0
capset({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=0}) = 0
prctl(PR_SET_DUMPABLE, SUID_DUMP_USER)  = 0
prctl(PR_SET_PDEATHSIG, SIGKILL)        = 0
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
close(5)                                = 0
openat(4, "self/fd", O_RDONLY|O_NOCTTY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 5
fstat(5, {st_mode=S_IFDIR|0500, st_size=18, ...}) = 0
fcntl(5, F_GETFL)                       = 0x18800 (flags O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY)
fcntl(5, F_SETFD, FD_CLOEXEC)           = 0
getdents64(5, 0x303600b0 /* 20 entries */, 32768) = 480
close(3)                                = 0
close(4)                                = 0
close(13)                               = 0
close(14)                               = 0
close(74)                               = 0
close(78)                               = 0
close(114)                              = 0
close(116)                              = 0
close(148)                              = 0
close(153)                              = 0
close(159)                              = 0
close(173)                              = 0
close(174)                              = 0
close(197)                              = 0
getdents64(5, 0x303600b0 /* 0 entries */, 32768) = 0
close(5)                                = 0
signalfd4(-1, [CHLD], 8, SFD_CLOEXEC|SFD_NONBLOCK) = 3
poll([{fd=3, events=POLLIN}], 1, -1steam.sh[223047]: Running Steam on nixos 25.11 64-bit
steam.sh[223047]: STEAM_RUNTIME is enabled automatically
setup.sh[223104]: Steam runtime environment up-to-date!
steam.sh[223047]: Log already open
steam.sh[223047]: Using supervisor /home/magames/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steam.sh[223047]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2025-07-10 10:24:41] Startup - updater built Apr 21 2025 19:22:49
[2025-07-10 10:24:41] Startup - Steam Client launched with: '/home/magames/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened' '%U'
Looks like steam didn't shutdown cleanly, scheduling immediate update check
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2025-07-10 10:24:41] Process started with command-line: '/home/magames/.local/share/Steam/ubuntu12_32/steam' '-child-update-ui' '-child-update-ui-socket' '9' '-srt-logger-opened' '%U'
07/10 10:24:41 minidumps folder is set to /tmp/dumps
ILocalize::AddFile() failed to load file "public/steambootstrapper_english.txt".
[2025-07-10 10:24:41] Using update UI: xwin
07/10 10:24:41 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(223145)
[2025-07-10 10:24:41] Create window
[2025-07-10 10:24:41] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2025-07-10 10:24:41] Using the following download hosts for Public, Realm steamglobal
[2025-07-10 10:24:41] 1. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
07/10 10:24:41 minidumps folder is set to /tmp/dumps
[2025-07-10 10:24:41] Checking for update on startup
ILocalize::AddFile() failed to load file "public/steambootstrapper_english.txt".
[2025-07-10 10:24:41] Checking for available update...
[2025-07-10 10:24:41] Downloading manifest: https://client-update.steamstatic.com/steam_client_ubuntu12
[2025-07-10 10:24:41] Manifest download: send request
SteamUpdateUI: An X Error occurred
X Error of failed request:  BadValue (integer parameter out of range for operation)
[2025-07-10 10:24:41] Manifest download: waiting for download to finish
[2025-07-10 10:24:41] Manifest download: finished
[2025-07-10 10:24:41] Downloaded new manifest: /steam_client_ubuntu12 version 1751405894, installed version 0, existing pending version 0
[2025-07-10 10:24:41] Package file bins_ubuntu12.zip.vz.5cc501f754dd7f2c29d5b401daab722880118bdc_38469948 missing or incorrect size
[2025-07-10 10:24:41] Package file webkit_ubuntu12.zip.vz.418308643ba023d441faf7941fccd29c1fc635d4_89732573 missing or incorrect size
[2025-07-10 10:24:41] Package file runtime_scout_ubuntu12.zip.c12046f78720e65a14b7bb52491cf7a094efd35b missing or incorrect size
[2025-07-10 10:24:41] Package file runtime_steamrt_ubuntu12.zip.vz.6b85a5777252c3dd5c706a6a7f88d4c22d53d7a2_76990501 missing or incorrect size
[2025-07-10 10:24:41] Add pending download: https://client-update.steamstatic.com/bins_ubuntu12.zip.vz.5cc501f754dd7f2c29d5b401daab722880118bdc_38469948
[2025-07-10 10:24:41] Manifest download: send request
[2025-07-10 10:24:41] Add pending download: https://client-update.steamstatic.com/webkit_ubuntu12.zip.vz.418308643ba023d441faf7941fccd29c1fc635d4_89732573
[2025-07-10 10:24:41] Manifest download: send request
[2025-07-10 10:24:41] Add pending download: https://client-update.steamstatic.com/runtime_scout_ubuntu12.zip.c12046f78720e65a14b7bb52491cf7a094efd35b
[2025-07-10 10:24:41] Manifest download: send request
[2025-07-10 10:24:41] Add pending download: https://client-update.steamstatic.com/runtime_steamrt_ubuntu12.zip.vz.6b85a5777252c3dd5c706a6a7f88d4c22d53d7a2_76990501
[2025-07-10 10:24:41] Manifest download: send request
[2025-07-10 10:24:41] Downloading update (349 of 261,983 KB)...
[2025-07-10 10:24:42] Downloading update (2,760 of 261,983 KB)...
[2025-07-10 10:24:42] Downloading update (5,257 of 261,983 KB)...
[2025-07-10 10:24:42] Downloading update (7,898 of 261,983 KB)...
[2025-07-10 10:24:42] Downloading update (10,493 of 261,983 KB)...
[2025-07-10 10:24:43] Downloading update (13,122 of 261,983 KB)...
[2025-07-10 10:24:43] Downloading update (15,658 of 261,983 KB)...
[2025-07-10 10:24:43] Downloading update (18,230 of 261,983 KB)...
[2025-07-10 10:24:43] Downloading update (20,947 of 261,983 KB)...
[2025-07-10 10:24:44] Downloading update (23,679 of 261,983 KB)...
[2025-07-10 10:24:44] Downloading update (26,306 of 261,983 KB)...
[2025-07-10 10:24:44] Downloading update (29,003 of 261,983 KB)...
[2025-07-10 10:24:44] Downloading update (31,722 of 261,983 KB)...
[2025-07-10 10:24:45] Downloading update (34,386 of 261,983 KB)...
[2025-07-10 10:24:45] Downloading update (37,054 of 261,983 KB)...
[2025-07-10 10:24:45] Downloading update (39,807 of 261,983 KB)...
[2025-07-10 10:24:45] Downloading update (42,517 of 261,983 KB)...
[2025-07-10 10:24:46] Downloading update (45,118 of 261,983 KB)...
[2025-07-10 10:24:46] Downloading update (47,578 of 261,983 KB)...
[2025-07-10 10:24:46] Downloading update (50,223 of 261,983 KB)...
[2025-07-10 10:24:46] Downloading update (52,981 of 261,983 KB)...
[2025-07-10 10:24:47] Downloading update (55,593 of 261,983 KB)...
[2025-07-10 10:24:47] Downloading update (58,265 of 261,983 KB)...
[2025-07-10 10:24:47] Downloading update (60,896 of 261,983 KB)...
[2025-07-10 10:24:47] Downloading update (63,844 of 261,983 KB)...
[2025-07-10 10:24:48] Downloading update (66,588 of 261,983 KB)...
[2025-07-10 10:24:48] Downloading update (69,529 of 261,983 KB)...
[2025-07-10 10:24:48] Downloading update (72,213 of 261,983 KB)...
[2025-07-10 10:24:48] Downloading update (74,909 of 261,983 KB)...
[2025-07-10 10:24:49] Downloading update (77,262 of 261,983 KB)...
[2025-07-10 10:24:49] Downloading update (80,177 of 261,983 KB)...
[2025-07-10 10:24:49] Downloading update (82,951 of 261,983 KB)...
[2025-07-10 10:24:49] Downloading update (85,520 of 261,983 KB)...
[2025-07-10 10:24:50] Downloading update (88,224 of 261,983 KB)...
[2025-07-10 10:24:50] Downloading update (91,081 of 261,983 KB)...
[2025-07-10 10:24:50] Downloading update (93,976 of 261,983 KB)...
[2025-07-10 10:24:50] Downloading update (96,731 of 261,983 KB)...
[2025-07-10 10:24:51] Downloading update (99,555 of 261,983 KB)...
[2025-07-10 10:24:51] Downloading update (102,172 of 261,983 KB)...
[2025-07-10 10:24:51] Downloading update (105,013 of 261,983 KB)...
[2025-07-10 10:24:51] Downloading update (107,744 of 261,983 KB)...
)    = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>) = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>^Cstrace: Process 223039 detached
 <detached ...>
```
### Additional context

_No response_

### System metadata

╰─❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250710.2bc8941`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/cy5db8lv9yj536qvly2khhqglr6gz2al-source`

### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424083
