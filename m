From: "satr14washere" <satr14washere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thinkfan: "thinkpad_acpi doesn't seem to support fan_control" when its enabled
Date: Mon, 26 May 2025 13:58:59 +0000
Message-ID: <395739.c2909853353@nixpkgs.nixlore.dev>
In-Reply-To: <395739@nixpkgs.nixlore.dev>
References: <395739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395739#issuecomment-2909853353
X-GitHub-Login: satr14washere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @rnhmjoj i ran thinkfan manually with strace, heres the output if its useful

```
$ sudo strace thinkfan -c /nix/store/lmzmja4rvqfv0194z3bh2dwm3f83m3xs-thinkfan.yaml
execve("/run/current-system/sw/bin/thinkfan", ["thinkfan", "-c", "/nix/store/lmzmja4rvqfv0194z3bh2"...], 0x7fff2d437440 /* 42 vars */) = 0
brk(NULL)                               = 0x18910000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f41e63c2000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/glibc-hwcaps/x86-64-v3/libyaml-cpp.so.0.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd6edcfbd0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/glibc-hwcaps/x86-64-v2/libyaml-cpp.so.0.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd6edcfbd0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/libyaml-cpp.so.0.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/glibc-hwcaps/x86-64-v3/libyaml-cpp.so.0.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd6edcfbd0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/glibc-hwcaps/x86-64-v2/libyaml-cpp.so.0.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd6edcfbd0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/libyaml-cpp.so.0.8", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=625784, ...}) = 0
mmap(NULL, 559808, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f41e6339000
mmap(0x7f41e634e000, 401408, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15000) = 0x7f41e634e000
mmap(0x7f41e63b0000, 57344, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x77000) = 0x7f41e63b0000
mmap(0x7f41e63be000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x85000) = 0x7f41e63be000
mmap(0x7f41e63c1000, 2752, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f41e63c1000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd6edcfbb0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd6edcfbb0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/glibc-hwcaps/x86-64-v3/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd6edcfbb0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/glibc-hwcaps/x86-64-v2/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd6edcfbb0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=3168280, ...}) = 0
mmap(NULL, 2560064, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f41e6000000
mmap(0x7f41e60a5000, 1232896, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa5000) = 0x7f41e60a5000
mmap(0x7f41e61d2000, 581632, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d2000) = 0x7f41e61d2000
mmap(0x7f41e6260000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x260000) = 0x7f41e6260000
mmap(0x7f41e626e000, 12352, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f41e626e000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1037328, ...}) = 0
mmap(NULL, 950296, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f41e5f17000
mmap(0x7f41e5f27000, 512000, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000) = 0x7f41e5f27000
mmap(0x7f41e5fa4000, 368640, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8d000) = 0x7f41e5fa4000
mmap(0x7f41e5ffe000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe7000) = 0x7f41e5ffe000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0444, st_size=201072, ...}) = 0
mmap(NULL, 184808, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f41e630b000
mmap(0x7f41e630f000, 147456, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f41e630f000
mmap(0x7f41e6333000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f41e6333000
mmap(0x7f41e6337000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2c000) = 0x7f41e6337000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/y6bg8kbly9p7wyp0hyyqddgbjvxlpcjd-pipewire-1.4.2-jack/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/q2hsxy1p1s7cp4via6f518xq713jf2wi-yaml-cpp-0.8.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@\246\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
fstat(3, {st_mode=S_IFREG|0555, st_size=2392512, ...}) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
mmap(NULL, 2125272, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f41e5c00000
mmap(0x7f41e5c28000, 1531904, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f41e5c28000
mmap(0x7f41e5d9e000, 352256, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x19e000) = 0x7f41e5d9e000
mmap(0x7f41e5df4000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f3000) = 0x7f41e5df4000
mmap(0x7f41e5dfa000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f41e5dfa000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f41e6309000
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f41e6306000
arch_prctl(ARCH_SET_FS, 0x7f41e6306740) = 0
set_tid_address(0x7f41e6306a10)         = 19180
set_robust_list(0x7f41e6306a20, 24)     = 0
rseq(0x7f41e6307060, 0x20, 0, 0x53053053) = 0
mprotect(0x7f41e5df4000, 16384, PROT_READ) = 0
mprotect(0x7f41e6337000, 4096, PROT_READ) = 0
mprotect(0x7f41e5ffe000, 4096, PROT_READ) = 0
mprotect(0x7f41e6260000, 53248, PROT_READ) = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f41e6303000
mprotect(0x7f41e63be000, 8192, PROT_READ) = 0
mprotect(0x464000, 8192, PROT_READ)     = 0
mprotect(0x7f41e6400000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
futex(0x7f41e626e6bc, FUTEX_WAKE_PRIVATE, 2147483647) = 0
getrandom("\xad\x8a\xb5\x01\xa0\xdc\x91\xb3", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x18910000
brk(0x18931000)                         = 0x18931000
ioctl(1, TCGETS, {c_iflag=ICRNL|IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
rt_sigaction(SIGHUP, {sa_handler=0x423180, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f41e5c41470}, NULL, 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x423180, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f41e5c41470}, NULL, 8) = 0
rt_sigaction(SIGTERM, {sa_handler=0x423180, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f41e5c41470}, NULL, 8) = 0
rt_sigaction(SIGUSR1, {sa_handler=0x423180, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f41e5c41470}, NULL, 8) = 0
rt_sigaction(SIGWINCH, {sa_handler=0x423180, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f41e5c41470}, NULL, 8) = 0
rt_sigaction(SIGSEGV, {sa_handler=0x423180, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f41e5c41470}, NULL, 8) = 0
rt_sigaction(SIGUSR2, {sa_handler=0x423180, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f41e5c41470}, NULL, 8) = 0
openat(AT_FDCWD, "/run/thinkfan.pid", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/lmzmja4rvqfv0194z3bh2dwm3f83m3xs-thinkfan.yaml", O_RDONLY) = 3
lseek(3, 0, SEEK_END)                   = 199
lseek(3, 0, SEEK_CUR)                   = 199
lseek(3, 0, SEEK_SET)                   = 0
read(3, "fans:\n- tpacpi: /proc/acpi/ibm/f"..., 8191) = 199
openat(AT_FDCWD, "/sys/devices/platform/coretemp.0/hwmon", O_RDONLY) = 4
brk(0x18953000)                         = 0x18953000
brk(0x18951000)                         = 0x18951000
close(4)                                = 0
futex(0x7f41e6338070, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/proc/acpi/ibm/fan", O_WRONLY|O_CREAT|O_TRUNC, 0666) = -1 ENOENT (No such file or directory)
write(2, "\nERROR: ~TpFanDriver: Resetting "..., 92
ERROR: ~TpFanDriver: Resetting fan control in /proc/acpi/ibm/fan: No such file or directory) = 92
write(2, "\n", 1
)                       = 1
close(3)                                = 0
openat(AT_FDCWD, "/proc/acpi/ibm/fan", O_RDWR) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/proc/acpi/ibm/fan", O_WRONLY|O_CREAT|O_TRUNC, 0666) = -1 ENOENT (No such file or directory)
write(2, "ERROR: ~TpFanDriver: Resetting f"..., 91ERROR: ~TpFanDriver: Resetting fan control in /proc/acpi/ibm/fan: No such file or directory) = 91
write(2, "\n", 1
)                       = 1
write(2, "ERROR: init: Initializing fan co"..., 86ERROR: init: Initializing fan control in /proc/acpi/ibm/fan: No such file or directory) = 86
write(2, "\n", 1
)                       = 1
exit_group(1)                           = ?
+++ exited with 1 +++
```
