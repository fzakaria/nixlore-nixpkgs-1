From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: `ssh -T git@github.com` results in `Shell "bash" is not executable`
Date: Tue, 11 Feb 2025 04:37:41 +0000
Message-ID: <381066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381066
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

ssh or a dependency uses the `SHELL` environment variable to "shell out" for some function.  On NixOS, this results in an error message during execution, and prevents upstream tools from functioning properly, such as `git` and `magit`.

### Steps to reproduce

Follow [these](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection) instructions to configure github access.  Then, in a bash shell, with `SHELL` environment variable set to `bash`, execute the following: `ssh -T git@github.com`.

### Expected behaviour

You should see this message instead: `Hi <user>! You've successfully authenticated, but GitHub does not provide shell access.`

### Screenshots

_No response_

### Relevant log output

I captured the command using strace
```console
execve("/run/current-system/sw/bin/ssh", ["ssh", "-T", "git@github.com"], 0x7ffdf14e8610 /* 80 vars */) = 0
brk(NULL)                               = 0x55f425008000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fded09a5000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/glibc-hwcaps/x86-64-v3/libldns.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/glibc-hwcaps/x86-64-v3/", 0x7ffe55f619e0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/glibc-hwcaps/x86-64-v2/libldns.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/glibc-hwcaps/x86-64-v2/", 0x7ffe55f619e0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/libldns.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/glibc-hwcaps/x86-64-v3/libldns.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/glibc-hwcaps/x86-64-v3/", 0x7ffe55f619e0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/glibc-hwcaps/x86-64-v2/libldns.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/glibc-hwcaps/x86-64-v2/", 0x7ffe55f619e0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/libldns.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/lkz5mq927ghl4wg90cnmblxx4cwda7d3-ldns-1.8.4/lib/glibc-hwcaps/x86-64-v3/libldns.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/lkz5mq927ghl4wg90cnmblxx4cwda7d3-ldns-1.8.4/lib/glibc-hwcaps/x86-64-v3/", 0x7ffe55f619e0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/lkz5mq927ghl4wg90cnmblxx4cwda7d3-ldns-1.8.4/lib/glibc-hwcaps/x86-64-v2/libldns.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/lkz5mq927ghl4wg90cnmblxx4cwda7d3-ldns-1.8.4/lib/glibc-hwcaps/x86-64-v2/", 0x7ffe55f619e0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/lkz5mq927ghl4wg90cnmblxx4cwda7d3-ldns-1.8.4/lib/libldns.so.3", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=525552, ...}) = 0
mmap(NULL, 458792, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fded0934000
mmap(0x7fded094f000, 245760, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1b000) = 0x7fded094f000
mmap(0x7fded098b000, 77824, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x57000) = 0x7fded098b000
mmap(0x7fded099e000, 28672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6a000) = 0x7fded099e000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=6387768, ...}) = 0
mmap(NULL, 5741712, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fded0200000
mmap(0x7fded02c4000, 3588096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc4000) = 0x7fded02c4000
mmap(0x7fded0630000, 933888, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x430000) = 0x7fded0630000
mmap(0x7fded0714000, 405504, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x513000) = 0x7fded0714000
mmap(0x7fded0777000, 11408, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fded0777000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/libz.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=124480, ...}) = 0
mmap(NULL, 118800, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fded0916000
mmap(0x7fded0919000, 73728, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7fded0919000
mmap(0x7fded092b000, 28672, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15000) = 0x7fded092b000
mmap(0x7fded0932000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1b000) = 0x7fded0932000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/l5g2v1jgfyf3j0jp9iv5b79fi8yrwzpp-zlib-1.3.1/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/lkz5mq927ghl4wg90cnmblxx4cwda7d3-ldns-1.8.4/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v3/", 0x7ffe55f61980, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v2/", 0x7ffe55f61980, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@\244\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
fstat(3, {st_mode=S_IFREG|0555, st_size=2335712, ...}) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
mmap(NULL, 2067928, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fded0007000
mmap(0x7fded002f000, 1474560, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7fded002f000
mmap(0x7fded0197000, 352256, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x190000) = 0x7fded0197000
mmap(0x7fded01ed000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1e5000) = 0x7fded01ed000
mmap(0x7fded01f3000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fded01f3000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/lib/libssl.so.3", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1262888, ...}) = 0
mmap(NULL, 1095536, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fded080a000
mmap(0x7fded082f000, 684032, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x25000) = 0x7fded082f000
mmap(0x7fded08d6000, 200704, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xcc000) = 0x7fded08d6000
mmap(0x7fded0907000, 61440, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xfd000) = 0x7fded0907000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fded0808000
openat(AT_FDCWD, "/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=15688, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fded0803000
mmap(0x7fded0804000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7fded0804000
mmap(0x7fded0805000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fded0805000
mmap(0x7fded0806000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fded0806000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=16536, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fded07fe000
mmap(0x7fded07ff000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7fded07ff000
mmap(0x7fded0800000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fded0800000
mmap(0x7fded0801000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fded0801000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fded07fc000
arch_prctl(ARCH_SET_FS, 0x7fded07fcb80) = 0
set_tid_address(0x7fded07fce50)         = 49014
set_robust_list(0x7fded07fce60, 24)     = 0
rseq(0x7fded07fd4a0, 0x20, 0, 0x53053053) = 0
mprotect(0x7fded01ed000, 16384, PROT_READ) = 0
mprotect(0x7fded0801000, 4096, PROT_READ) = 0
mprotect(0x7fded0806000, 4096, PROT_READ) = 0
mprotect(0x7fded0714000, 393216, PROT_READ) = 0
mprotect(0x7fded0907000, 45056, PROT_READ) = 0
mprotect(0x7fded0932000, 4096, PROT_READ) = 0
mprotect(0x7fded099e000, 8192, PROT_READ) = 0
mprotect(0x55f3f6077000, 16384, PROT_READ) = 0
mprotect(0x7fded09dc000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
openat(AT_FDCWD, "/dev/null", O_RDWR)   = 3
close(3)                                = 0
close_range(3, 2147483647, 0)           = 0
getrandom("\xa3\xac\xc3\x7a\xf2\x3c\x19\x60", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x55f425008000
brk(0x55f425029000)                     = 0x55f425029000
futex(0x7fded07773b4, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded07773a8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded07773a0, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded07774b0, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0777390, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0777388, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0777510, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0776f4c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0776e84, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded07773ec, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0776e78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0777398, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/nix/store/zs44kdd3k01schy32fa916pa17gr7y68-openssl-3.3.2/etc/ssl/openssl.cnf", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=12328, ...}) = 0
read(3, "#\n# OpenSSL example configuratio"..., 4096) = 4096
read(3, "d attributes must be the same, a"..., 4096) = 4096
read(3, "coding of an extension: beware e"..., 4096) = 4096
read(3, "cert = $insta::certout # insta.c"..., 4096) = 40
read(3, "", 4096)                       = 0
close(3)                                = 0
futex(0x7fded0776c48, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0776c8c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded077735c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0777354, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0776c28, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7fded0777380, FUTEX_WAKE_PRIVATE, 2147483647) = 0
brk(0x55f42504a000)                     = 0x55f42504a000
getpid()                                = 49014
brk(0x55f42506b000)                     = 0x55f42506b000
brk(0x55f42506a000)                     = 0x55f42506a000
getrandom("\xfe\x8f\x95\xe0\x78\xe1\xa3\xc0\xdc\xd4\x9e\xd1\xf8\x86\x0c\xbd\x78\xc7\x7d\xba\xd5\x5b\xf4\x6e\x30\x49\xf1\xec\x12\xc0\x32\xea"..., 48, 0) = 48
getrandom("\xd9\x0d\x54\x86\x90\x56\x7d\x9f\xc3\x8f\xf7\x2b\x34\x7a\x52\x06\xad\xcb\x60\xa7\x0e\x57\x30\xe0\x87\xcf\x13\xd4\x45\x76\xbd\xb0"..., 48, 0) = 48
getuid()                                = 1000
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
sendto(3, "\2\0\0\0\v\0\0\0\7\0\0\0passwd\0", 19, MSG_NOSIGNAL, NULL, 0) = 19
poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=3, revents=POLLIN|POLLHUP}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="", iov_len=7}, {iov_base="", iov_len=8}], msg_iovlen=2, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 0
close(3)                                = 0
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
sendto(3, "\2\0\0\0\1\0\0\0\5\0\0\0001000\0", 17, MSG_NOSIGNAL, NULL, 0) = 17
poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=3, revents=POLLIN|POLLHUP}])
read(3, "\2\0\0\0\1\0\0\0\16\0\0\0\2\0\0\0\350\3\0\0d\0\0\0\23\0\0\0\24\0\0\0"..., 36) = 36
read(3, "crinklywrappr\0x\0Daniel Fitzpatri"..., 87) = 87
close(3)                                = 0
umask(077)                              = 022
umask(022)                              = 077
openat(AT_FDCWD, "/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=3061520, ...}) = 0
mmap(NULL, 3061520, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7fdecfc00000
close(3)                                = 0
rt_sigaction(SIGPIPE, {sa_handler=SIG_IGN, sa_mask=~[RTMIN RT_1], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fded0047620}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
openat(AT_FDCWD, "/home/crinklywrappr/.ssh/config", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=60, ...}) = 0
getuid()                                = 1000
fstat(3, {st_mode=S_IFREG|0644, st_size=60, ...}) = 0
read(3, "Host github.com\n  User git\n  Ide"..., 4096) = 60
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/ssh/ssh_config", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=700, ...}) = 0
read(3, "# Custom options from `extraConf"..., 4096) = 700
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 4
connect(4, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
sendto(4, "\2\0\0\0\22\0\0\0\t\0\0\0services\0", 21, MSG_NOSIGNAL, NULL, 0) = 21
poll([{fd=4, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=4, revents=POLLIN|POLLHUP}])
recvmsg(4, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="", iov_len=9}, {iov_base="", iov_len=8}], msg_iovlen=2, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 0
close(4)                                = 0
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 4
connect(4, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
sendto(4, "\2\0\0\0\20\0\0\0\10\0\0\0ssh/tcp\0", 20, MSG_NOSIGNAL, NULL, 0) = 20
poll([{fd=4, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=4, revents=POLLIN|POLLHUP}])
read(4, "\2\0\0\0\1\0\0\0\4\0\0\0\4\0\0\0\0\0\0\0\0\26\0\0", 24) = 24
readv(4, [{iov_base="ssh\0tcp\0", iov_len=8}], 1) = 8
close(4)                                = 0
uname({sysname="Linux", nodename="hyperion", ...}) = 0
access("bash", X_OK)                    = -1 ENOENT (No such file or directory)
getpid()                                = 49014
write(2, "Shell \"bash\" is not executable: "..., 59Shell "bash" is not executable: No such file or directory
) = 59
exit_group(255)                         = ?
+++ exited with 255 +++
```
### Additional context

Discourse thread here: https://discourse.nixos.org/t/ssh-error-shell-bash-is-not-executable-no-such-file-or-directory/60050

The strace output seems to implicate `ssh_config`.  That makes a _lot_ of sense.  Here is my `ssh_config`
```
# Custom options from `extraConfig`, to override generated options
# The SSH agent protocol doesn't have support for changing TTYs; however we
# can simulate this with the `exec` feature of openssh (see ssh_config(5))
# that hooks a command to the shell currently running the ssh program.
Match host * exec "/nix/store/gwgqdl0242ymlikq9s9s62gkp5cvyal3-bash-5.2p37/bin/bash -c '/nix/store/df7w62vxbv4vscbd9xivz5q8pnpx843m-gnupg-2.4.5/bin/gpg-connect-agent --quiet updatestartuptty /bye >/dev/null 2>&1'"


# Generated options from other settings
Host *
GlobalKnownHostsFile /etc/ssh/ssh_known_hosts


XAuthLocation /nix/store/qycgg8y6yhq20zxx0mxxidr6hp3x0dzb-xauth-1.1.3/bin/xauth
ForwardX11 no
```
My best guess is that The extraConfig custom options are outdated, and perhaps ssh is ignoring that line and executing default instructions.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.714287.a45fa362d887`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@dasJ @Conni2461 @helsinki-Jo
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381066
