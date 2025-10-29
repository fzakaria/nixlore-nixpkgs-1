From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2024.8.5191 -> 2025.0.5296
Date: Wed, 29 Oct 2025 10:09:37 +0000
Message-ID: <411943.c3460710808@nixpkgs.nixlore.dev>
In-Reply-To: <411943@nixpkgs.nixlore.dev>
References: <411943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-3460710808
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, thank you !!!

I have launched a session once again, in 2 minutes I gathered almost 200MB of logs.

I first search for `dcvclient` to get the `pid`, then searched the `pid`.
```
❯ ll workspaces-log.txt 
.rw-r--r-- 196M pol 29 oct 11:04 workspaces-log.txt
❯ rg 'dcvclient' workspaces-log.txt
2154588:[pid 23126] write(10, "Launching dcvclient...", 22) = 22
2154820:[pid 23611] execve("/usr/lib/x86_64-linux-gnu/workspacesclient/dcv/dcvclient", ["/usr/lib/x86_64-linux-gnu/worksp"..., "info", "--disable-prompt-reconnect", "--disable-quic-probe", "--connection-block-retry-attempt"..., "30", "--standalone"], 0x555b52c18db0 /* 123 vars */ <unfinished ...>
2155021:[pid 23611] execve("/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/.dcvclient-wrapped", ["/usr/lib/x86_64-linux-gnu/worksp"..., "info", "--disable-prompt-reconnect", "--disable-quic-probe", "--connection-block-retry-attempt"..., "30", "--standalone"], 0x55a5f347d8b0 /* 125 vars */) = 0
❯ rg '23611' workspaces-log.txt
1162731:[pid 23126] ppoll([{fd=3, events=POLLIN}, {fd=5, events=POLLIN}], 2, {tv_sec=1, tv_nsec=236119000}, NULL, 8 <unfinished ...>
1222766:[pid 23126] <... ppoll resumed>)        = 1 ([{fd=5, revents=POLLIN}], left {tv_sec=2, tv_nsec=462361198})
2154753:[pid 23408] mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_SHARED, 23, 0x120438000strace: Process 23611 attached
2154755:[pid 23126] <... clone resumed>, child_tidptr=0x7f8bd438b250) = 23611
2154757:[pid 23611] set_robust_list(0x7f8bd438b260, 24) = 0
2154769:[pid 23611] rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[CHLD], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f8bdbc419c0} <unfinished ...>
2154771:[pid 23611] <... rt_sigaction resumed>, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
2154773:[pid 23611] rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[INT], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f8bdbc419c0} <unfinished ...>
2154775:[pid 23611] <... rt_sigaction resumed>, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
2154777:[pid 23611] rt_sigaction(SIGTERM, {sa_handler=SIG_DFL, sa_mask=[TERM], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f8bdbc419c0} <unfinished ...>
2154779:[pid 23611] <... rt_sigaction resumed>, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
2154781:[pid 23611] rt_sigaction(SIGHUP, {sa_handler=SIG_DFL, sa_mask=[HUP], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f8bdbc419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
2154782:[pid 23611] rt_sigaction(SIGPIPE, {sa_handler=SIG_DFL, sa_mask=[PIPE], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f8bdbc419c0} <unfinished ...>
2154784:[pid 23611] <... rt_sigaction resumed>, {sa_handler=SIG_IGN, sa_mask=[PIPE], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f8bdbc419c0}, 8) = 0
2154785:[pid 23611] close(49 <unfinished ...>
2154787:[pid 23611] <... close resumed>)        = 0
2154788:[pid 23611] close(45)                   = 0
2154790:[pid 23611] close(47 <unfinished ...>
2154792:[pid 23611] <... close resumed>)        = 0
2154793:[pid 23611] dup2(27, 0 <unfinished ...>
2154795:[pid 23611] <... dup2 resumed>)         = 0
2154796:[pid 23611] fcntl(27, F_SETFD, FD_CLOEXEC) = 0
2154797:[pid 23611] dup2(48, 1 <unfinished ...>
2154799:[pid 23611] <... dup2 resumed>)         = 1
2154801:[pid 23611] fcntl(48, F_SETFD, FD_CLOEXEC <unfinished ...>
2154803:[pid 23611] <... fcntl resumed>)        = 0
2154805:[pid 23611] fcntl(1, F_DUPFD, 3)        = 45
2154806:[pid 23611] dup2(45, 2 <unfinished ...>
2154808:[pid 23611] <... dup2 resumed>)         = 2
2154809:[pid 23611] fcntl(45, F_SETFD, FD_CLOEXEC) = 0
2154810:[pid 23611] dup2(50, 3)                 = 3
2154812:[pid 23611] fcntl(3, F_SETFD, FD_CLOEXEC <unfinished ...>
2154814:[pid 23611] <... fcntl resumed>)        = 0
2154816:[pid 23611] close_range(4, 4294967295, 0 <unfinished ...>
2154818:[pid 23611] <... close_range resumed>)  = 0
2154820:[pid 23611] execve("/usr/lib/x86_64-linux-gnu/workspacesclient/dcv/dcvclient", ["/usr/lib/x86_64-linux-gnu/worksp"..., "info", "--disable-prompt-reconnect", "--disable-quic-probe", "--connection-block-retry-attempt"..., "30", "--standalone"], 0x555b52c18db0 /* 123 vars */ <unfinished ...>
2154930:[pid 23611] <... execve resumed>)       = 0
2154934:[pid 23611] brk(NULL <unfinished ...>
2154936:[pid 23611] <... brk resumed>)          = 0x55a5f347d000
2154937:[pid 23126] pidfd_open(23611, 0)        = 27
2154938:[pid 23611] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0 <unfinished ...>
2154940:[pid 23611] <... mmap resumed>)         = 0x7fb1cbb70000
2154942:[pid 23611] access("/etc/ld-nix.so.preload", R_OK <unfinished ...>
2154945:[pid 23611] <... access resumed>)       = -1 ENOENT (No such file or directory)
2154948:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC <unfinished ...>
2154950:[pid 23611] <... openat resumed>)       = -1 ENOENT (No such file or directory)
2154953:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/glibc-hwcaps/x86-64-v3/" <unfinished ...>
2154955:[pid 23611] <... newfstatat resumed>, 0x7ffff9f0fef0, 0) = -1 ENOENT (No such file or directory)
2154957:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC <unfinished ...>
2154959:[pid 23611] <... openat resumed>)       = -1 ENOENT (No such file or directory)
2154962:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/glibc-hwcaps/x86-64-v2/" <unfinished ...>
2154964:[pid 23611] <... newfstatat resumed>, 0x7ffff9f0fef0, 0) = -1 ENOENT (No such file or directory)
2154966:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2154967:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
2154969:[pid 23611] openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC <unfinished ...>
2154971:[pid 23611] <... openat resumed>)       = -1 ENOENT (No such file or directory)
2154973:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/" <unfinished ...>
2154975:[pid 23611] <... newfstatat resumed>, 0x7ffff9f0fef0, 0) = -1 ENOENT (No such file or directory)
2154977:[pid 23611] openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC <unfinished ...>
2154979:[pid 23611] <... openat resumed>)       = -1 ENOENT (No such file or directory)
2154980:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/" <unfinished ...>
2154982:[pid 23611] <... newfstatat resumed>, 0x7ffff9f0fef0, 0) = -1 ENOENT (No such file or directory)
2154984:[pid 23611] openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
2154986:[pid 23611] read(3 <unfinished ...>
2154988:[pid 23611] <... read resumed>, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\246\2\0\0\0\0\0"..., 832) = 832
2154990:[pid 23611] pread64(3 <unfinished ...>
2154992:[pid 23611] <... pread64 resumed>, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
2154994:[pid 23611] fstat(3 <unfinished ...>
2154996:[pid 23611] <... fstat resumed>, {st_mode=S_IFREG|0555, st_size=2400760, ...}) = 0
2154997:[pid 23611] pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
2154998:[pid 23611] mmap(NULL, 2133464, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0 <unfinished ...>
2155000:[pid 23611] <... mmap resumed>)         = 0x7fb1cb800000
2155002:[pid 23611] mmap(0x7fb1cb828000, 1568768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000 <unfinished ...>
2155004:[pid 23611] <... mmap resumed>)         = 0x7fb1cb828000
2155005:[pid 23611] mmap(0x7fb1cb9a7000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a7000) = 0x7fb1cb9a7000
2155006:[pid 23611] mmap(0x7fb1cb9f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f5000) = 0x7fb1cb9f6000
2155007:[pid 23611] mmap(0x7fb1cb9fc000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fb1cb9fc000
2155008:[pid 23611] close(3)                    = 0
2155009:[pid 23611] mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fb1cbb6d000
2155010:[pid 23611] arch_prctl(ARCH_SET_FS, 0x7fb1cbb6d740) = 0
2155011:[pid 23611] set_tid_address(0x7fb1cbb6da10) = 23611
2155012:[pid 23611] set_robust_list(0x7fb1cbb6da20, 24) = 0
2155013:[pid 23611] rseq(0x7fb1cbb6e060, 0x20, 0, 0x53053053) = 0
2155014:[pid 23611] mprotect(0x7fb1cb9f6000, 16384, PROT_READ) = 0
2155015:[pid 23611] mprotect(0x55a5cbf91000, 4096, PROT_READ) = 0
2155016:[pid 23611] mprotect(0x7fb1cbbaf000, 8192, PROT_READ) = 0
2155017:[pid 23611] prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
2155018:[pid 23611] getrandom("\x24\x48\x01\xf3\xd8\x99\x77\x1f", 8, GRND_NONBLOCK) = 8
2155019:[pid 23611] brk(NULL)                   = 0x55a5f347d000
2155020:[pid 23611] brk(0x55a5f349e000)         = 0x55a5f349e000
2155021:[pid 23611] execve("/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/.dcvclient-wrapped", ["/usr/lib/x86_64-linux-gnu/worksp"..., "info", "--disable-prompt-reconnect", "--disable-quic-probe", "--connection-block-retry-attempt"..., "30", "--standalone"], 0x55a5f347d8b0 /* 125 vars */) = 0
2155022:[pid 23611] brk(NULL)                   = 0x55f0e793b000
2155023:[pid 23611] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fb27ba0d000
2155024:[pid 23611] access("/etc/ld-nix.so.preload", R_OK) = -1 ENOENT (No such file or directory)
2155025:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/glibc-hwcaps/x86-64-v3/libdcv.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155026:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/glibc-hwcaps/x86-64-v3/", 0x7ffefbed9430, 0) = -1 ENOENT (No such file or directory)
2155027:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/glibc-hwcaps/x86-64-v2/libdcv.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155028:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/glibc-hwcaps/x86-64-v2/", 0x7ffefbed9430, 0) = -1 ENOENT (No such file or directory)
2155029:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libdcv.so", O_RDONLY|O_CLOEXEC) = 3
2155030:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155031:[pid 23611] fstat(3, {st_mode=S_IFREG|0444, st_size=17337584, ...}) = 0
2155032:[pid 23611] mmap(NULL, 17359624, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb27a800000
2155033:[pid 23611] mprotect(0x7fb27ac1a000, 12419072, PROT_NONE) = 0
2155034:[pid 23611] mmap(0x7fb27ac1a000, 8798208, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x41a000) = 0x7fb27ac1a000
2155035:[pid 23611] mmap(0x7fb27b47e000, 3616768, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc7e000) = 0x7fb27b47e000
2155036:[pid 23611] mmap(0x7fb27b7f2000, 622592, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xff1000) = 0x7fb27b7f2000
2155037:[pid 23611] mmap(0x7fb27b88a000, 17160, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fb27b88a000
2155038:[pid 23611] close(3)                    = 0
2155039:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgtk-3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155040:[pid 23611] openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 3
2155041:[pid 23611] fstat(3, {st_mode=S_IFREG|0644, st_size=55815, ...}) = 0
2155042:[pid 23611] mmap(NULL, 55815, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7fb27b9ff000
2155043:[pid 23611] close(3)                    = 0
2155044:[pid 23611] openat(AT_FDCWD, "/lib/libgtk-3.so.0", O_RDONLY|O_CLOEXEC) = 3
2155045:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155046:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=9614064, ...}) = 0
2155047:[pid 23611] mmap(NULL, 8467816, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279e00000
2155048:[pid 23611] mmap(0x7fb27a0da000, 3973120, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2da000) = 0x7fb27a0da000
2155049:[pid 23611] mmap(0x7fb27a4a4000, 1396736, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6a4000) = 0x7fb27a4a4000
2155050:[pid 23611] mmap(0x7fb27a5f9000, 90112, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7f8000) = 0x7fb27a5f9000
2155051:[pid 23611] mmap(0x7fb27a60f000, 17768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fb27a60f000
2155052:[pid 23611] close(3)                    = 0
2155053:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgdk-3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155054:[pid 23611] openat(AT_FDCWD, "/lib/libgdk-3.so.0", O_RDONLY|O_CLOEXEC) = 3
2155055:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155056:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=1363672, ...}) = 0
2155057:[pid 23611] mmap(NULL, 1130928, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb27b8ea000
2155058:[pid 23611] mmap(0x7fb27b91c000, 581632, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x32000) = 0x7fb27b91c000
2155059:[pid 23611] mmap(0x7fb27b9aa000, 294912, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc0000) = 0x7fb27b9aa000
2155060:[pid 23611] mmap(0x7fb27b9f2000, 49152, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x108000) = 0x7fb27b9f2000
2155061:[pid 23611] mmap(0x7fb27b9fe000, 432, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fb27b9fe000
2155062:[pid 23611] close(3)                    = 0
2155063:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libpangocairo-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155064:[pid 23611] openat(AT_FDCWD, "/lib/libpangocairo-1.0.so.0", O_RDONLY|O_CLOEXEC) = 3
2155065:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155066:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=84296, ...}) = 0
2155067:[pid 23611] mmap(NULL, 65712, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb27b8d9000
2155068:[pid 23611] mmap(0x7fb27b8df000, 28672, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7fb27b8df000
2155069:[pid 23611] mmap(0x7fb27b8e6000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xd000) = 0x7fb27b8e6000
2155070:[pid 23611] mmap(0x7fb27b8e8000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xf000) = 0x7fb27b8e8000
2155071:[pid 23611] close(3)                    = 0
2155072:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libpango-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155073:[pid 23611] openat(AT_FDCWD, "/lib/libpango-1.0.so.0", O_RDONLY|O_CLOEXEC) = 3
2155074:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155075:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=539496, ...}) = 0
2155076:[pid 23611] mmap(NULL, 469568, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb27a78d000
2155077:[pid 23611] mmap(0x7fb27a7a1000, 258048, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x14000) = 0x7fb27a7a1000
2155078:[pid 23611] mmap(0x7fb27a7e0000, 110592, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x53000) = 0x7fb27a7e0000
2155079:[pid 23611] mmap(0x7fb27a7fb000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6d000) = 0x7fb27a7fb000
2155080:[pid 23611] close(3)                    = 0
2155081:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libcairo-gobject.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155082:[pid 23611] openat(AT_FDCWD, "/lib/libcairo-gobject.so.2", O_RDONLY|O_CLOEXEC) = 3
2155083:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155084:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=49096, ...}) = 0
2155085:[pid 23611] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fb27b8d7000
2155086:[pid 23611] mmap(NULL, 41256, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb27b8cc000
2155087:[pid 23611] mmap(0x7fb27b8d0000, 8192, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7fb27b8d0000
2155088:[pid 23611] mmap(0x7fb27b8d2000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7fb27b8d2000
2155089:[pid 23611] mmap(0x7fb27b8d4000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8000) = 0x7fb27b8d4000
2155090:[pid 23611] close(3)                    = 0
2155091:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libcairo.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155092:[pid 23611] openat(AT_FDCWD, "/lib/libcairo.so.2", O_RDONLY|O_CLOEXEC) = 3
2155093:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155094:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=1544456, ...}) = 0
2155095:[pid 23611] mmap(NULL, 1362728, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb27a640000
2155096:[pid 23611] mmap(0x7fb27a655000, 1019904, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15000) = 0x7fb27a655000
2155097:[pid 23611] mmap(0x7fb27a74e000, 229376, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10e000) = 0x7fb27a74e000
2155098:[pid 23611] mmap(0x7fb27a786000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x146000) = 0x7fb27a786000
2155099:[pid 23611] mmap(0x7fb27a78c000, 2856, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fb27a78c000
2155100:[pid 23611] close(3)                    = 0
2155101:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgdk_pixbuf-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155102:[pid 23611] openat(AT_FDCWD, "/lib/libgdk_pixbuf-2.0.so.0", O_RDONLY|O_CLOEXEC) = 3
2155103:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155104:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=221224, ...}) = 0
2155105:[pid 23611] mmap(NULL, 184760, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb27b89e000
2155106:[pid 23611] mmap(0x7fb27b8a6000, 110592, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8000) = 0x7fb27b8a6000
2155107:[pid 23611] mmap(0x7fb27b8c1000, 36864, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x23000) = 0x7fb27b8c1000
2155108:[pid 23611] mmap(0x7fb27b8ca000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2c000) = 0x7fb27b8ca000
2155109:[pid 23611] close(3)                    = 0
2155110:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155111:[pid 23611] openat(AT_FDCWD, "/lib/libgio-2.0.so.0", O_RDONLY|O_CLOEXEC) = 3
2155112:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155113:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=2565896, ...}) = 0
2155114:[pid 23611] mmap(NULL, 2098504, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279a00000
2155115:[pid 23611] mmap(0x7fb279a44000, 1249280, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x44000) = 0x7fb279a44000
2155116:[pid 23611] mmap(0x7fb279b75000, 520192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x175000) = 0x7fb279b75000
2155117:[pid 23611] mmap(0x7fb279bf4000, 45056, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f4000) = 0x7fb279bf4000
2155118:[pid 23611] mmap(0x7fb279bff000, 5448, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fb279bff000
2155119:[pid 23611] close(3)                    = 0
2155120:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgobject-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155121:[pid 23611] openat(AT_FDCWD, "/lib/libgobject-2.0.so.0", O_RDONLY|O_CLOEXEC) = 3
2155122:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155123:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=485112, ...}) = 0
2155124:[pid 23611] mmap(NULL, 412712, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279d9b000
2155125:[pid 23611] mmap(0x7fb279dab000, 229376, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000) = 0x7fb279dab000
2155126:[pid 23611] mmap(0x7fb279de3000, 102400, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x48000) = 0x7fb279de3000
2155127:[pid 23611] mmap(0x7fb279dfc000, 16384, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x60000) = 0x7fb279dfc000
2155128:[pid 23611] close(3)                    = 0
2155129:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155130:[pid 23611] openat(AT_FDCWD, "/lib/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = 3
2155131:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155132:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=1612704, ...}) = 0
2155133:[pid 23611] mmap(NULL, 1434216, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279c3c000
2155134:[pid 23611] mmap(0x7fb279c5f000, 692224, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x23000) = 0x7fb279c5f000
2155135:[pid 23611] mmap(0x7fb279d08000, 589824, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xcc000) = 0x7fb279d08000
2155136:[pid 23611] mmap(0x7fb279d98000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15c000) = 0x7fb279d98000
2155137:[pid 23611] mmap(0x7fb279d9a000, 616, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fb279d9a000
2155138:[pid 23611] close(3)                    = 0
2155139:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155140:[pid 23611] openat(AT_FDCWD, "/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 3
2155141:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155142:[pid 23611] fstat(3, {st_mode=S_IFREG|0444, st_size=201064, ...}) = 0
2155143:[pid 23611] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fb27b89c000
2155144:[pid 23611] mmap(NULL, 184808, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279c0e000
2155145:[pid 23611] mmap(0x7fb279c12000, 147456, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7fb279c12000
2155146:[pid 23611] mmap(0x7fb279c36000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7fb279c36000
2155147:[pid 23611] mmap(0x7fb279c3a000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2c000) = 0x7fb279c3a000
2155148:[pid 23611] close(3)                    = 0
2155149:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155150:[pid 23611] openat(AT_FDCWD, "/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
2155151:[pid 23611] read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155152:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=1029504, ...}) = 0
2155153:[pid 23611] mmap(NULL, 946200, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279918000
2155154:[pid 23611] mmap(0x7fb279928000, 507904, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000) = 0x7fb279928000
2155155:[pid 23611] mmap(0x7fb2799a4000, 368640, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8c000) = 0x7fb2799a4000
2155156:[pid 23611] mmap(0x7fb2799fe000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe5000) = 0x7fb2799fe000
2155157:[pid 23611] close(3)                    = 0
2155158:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155159:[pid 23611] openat(AT_FDCWD, "/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
2155160:[pid 23611] read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\246\2\0\0\0\0\0"..., 832) = 832
2155161:[pid 23611] pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
2155162:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=2400760, ...}) = 0
2155163:[pid 23611] pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
2155164:[pid 23611] mmap(NULL, 2133464, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279600000
2155165:[pid 23611] mmap(0x7fb279628000, 1568768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7fb279628000
2155166:[pid 23611] mmap(0x7fb2797a7000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a7000) = 0x7fb2797a7000
2155167:[pid 23611] mmap(0x7fb2797f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f5000) = 0x7fb2797f6000
2155168:[pid 23611] mmap(0x7fb2797fc000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0 <unfinished ...>
2155170:[pid 23611] <... mmap resumed>)         = 0x7fb2797fc000
2155171:[pid 23611] close(3)                    = 0
2155172:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgstapp-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155174:[pid 23611] openat(AT_FDCWD, "/lib/libgstapp-1.0.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
2155176:[pid 23611] <... openat resumed>)       = 3
2155179:[pid 23611] read(3 <unfinished ...>
2155181:[pid 23611] <... read resumed>, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155183:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=109128, ...}) = 0
2155185:[pid 23611] mmap(NULL, 90544, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0 <unfinished ...>
2155187:[pid 23611] <... mmap resumed>)         = 0x7fb27a629000
2155188:[pid 23611] mmap(0x7fb27a62e000, 49152, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000 <unfinished ...>
2155190:[pid 23611] <... mmap resumed>)         = 0x7fb27a62e000
2155191:[pid 23611] mmap(0x7fb27a63a000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x11000 <unfinished ...>
2155194:[pid 23611] <... mmap resumed>)         = 0x7fb27a63a000
2155196:[pid 23611] mmap(0x7fb27a63e000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15000 <unfinished ...>
2155199:[pid 23611] <... mmap resumed>)         = 0x7fb27a63e000
2155202:[pid 23611] close(3 <unfinished ...>
2155205:[pid 23611] <... close resumed>)        = 0
2155208:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgstbase-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155210:[pid 23611] openat(AT_FDCWD, "/lib/libgstbase-1.0.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
2155213:[pid 23611] <... openat resumed>)       = 3
2155215:[pid 23611] read(3 <unfinished ...>
2155218:[pid 23611] <... read resumed>, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155221:[pid 23611] fstat(3 <unfinished ...>
2155224:[pid 23611] <... fstat resumed>, {st_mode=S_IFREG|0555, st_size=625544, ...}) = 0
2155228:[pid 23611] mmap(NULL, 553408, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0 <unfinished ...>
2155230:[pid 23611] <... mmap resumed>)         = 0x7fb279890000
2155232:[pid 23611] mmap(0x7fb2798a0000, 372736, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000 <unfinished ...>
2155234:[pid 23611] <... mmap resumed>)         = 0x7fb2798a0000
2155236:[pid 23611] mmap(0x7fb2798fb000, 106496, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6b000 <unfinished ...>
2155238:[pid 23611] <... mmap resumed>)         = 0x7fb2798fb000
2155239:[pid 23611] mmap(0x7fb279915000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x84000 <unfinished ...>
2155241:[pid 23611] <... mmap resumed>)         = 0x7fb279915000
2155242:[pid 23611] close(3)                    = 0
2155243:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgstreamer-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155244:[pid 23611] openat(AT_FDCWD, "/lib/libgstreamer-1.0.so.0", O_RDONLY|O_CLOEXEC) = 3
2155245:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155246:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=1727480, ...}) = 0
2155247:[pid 23611] mmap(NULL, 1493768, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279493000
2155248:[pid 23611] mmap(0x7fb2794c8000, 884736, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x35000) = 0x7fb2794c8000
2155249:[pid 23611] mmap(0x7fb2795a0000, 352256, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10d000) = 0x7fb2795a0000
2155250:[pid 23611] mmap(0x7fb2795f6000, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x162000) = 0x7fb2795f6000
2155251:[pid 23611] mmap(0x7fb2795ff000, 2824, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fb2795ff000
2155252:[pid 23611] close(3)                    = 0
2155253:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libgstaudio-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155254:[pid 23611] openat(AT_FDCWD, "/lib/libgstaudio-1.0.so.0", O_RDONLY|O_CLOEXEC) = 3
2155255:[pid 23611] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
2155256:[pid 23611] fstat(3, {st_mode=S_IFREG|0555, st_size=642512, ...}) = 0
2155257:[pid 23611] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fb27b89a000
2155258:[pid 23611] mmap(NULL, 563248, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fb279409000
2155259:[pid 23611] mmap(0x7fb27941b000, 360448, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x12000) = 0x7fb27941b000
2155260:[pid 23611] mmap(0x7fb279473000, 110592, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6a000) = 0x7fb279473000
2155261:[pid 23611] mmap(0x7fb27948e000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x84000) = 0x7fb27948e000
2155262:[pid 23611] close(3)                    = 0
2155263:[pid 23611] openat(AT_FDCWD, "/nix/store/hx97d8b2p4cp3c3kn90f1gz3dmbakz55-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155264:[pid 23611] openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155265:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/", 0x7ffefbed91d0, 0) = -1 ENOENT (No such file or directory)
2155266:[pid 23611] openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155267:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/", 0x7ffefbed91d0, 0) = -1 ENOENT (No such file or directory)
2155268:[pid 23611] openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155269:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
2155270:[pid 23611] openat(AT_FDCWD, "/nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155271:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v3/", 0x7ffefbed91d0, 0) = -1 ENOENT (No such file or directory)
2155272:[pid 23611] openat(AT_FDCWD, "/nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155273:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v2/", 0x7ffefbed91d0, 0) = -1 ENOENT (No such file or directory)
2155274:[pid 23611] openat(AT_FDCWD, "/nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc/lib/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2155275:[pid 23611] newfstatat(AT_FDCWD, "/nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
2155276:[pid 23611] writev(2, [{iov_base="/usr/lib/x86_64-linux-gnu/worksp"..., iov_len=56}, {iov_base=": ", iov_len=2}, {iov_base="error while loading shared libra"..., iov_len=36}, {iov_base=": ", iov_len=2}, {iov_base="libavcodec.so.61", iov_len=16}, {iov_base=": ", iov_len=2}, {iov_base="cannot open shared object file", iov_len=30}, {iov_base=": ", iov_len=2}, {iov_base="No such file or directory", iov_len=25}, {iov_base="\n", iov_len=1}], 10) = 172
2155278:[pid 23611] exit_group(127 <unfinished ...>
2155280:[pid 23611] <... exit_group resumed>)   = ?
2155285:[pid 23611] +++ exited with 127 +++
2155290:[pid 23128] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=23611, si_uid=1000, si_status=127, si_utime=0, si_stime=0} ---
2155295:[pid 23130] waitid(P_PIDFD, 27, {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=23611, si_uid=1000, si_status=127, si_utime=0, si_stime=0}, WNOHANG|WEXITED, NULL) = 0
2443181:[pid 23370] <... ppoll resumed>)        = 1 ([{fd=5, revents=POLLIN}], left {tv_sec=0, tv_nsec=368236117})
```
The complete compressed file (9.5MB) is available [here](https://drive.google.com/file/d/1ACEQ415r0FVvEdL29kybogZcmgMjPhGw/view?usp=sharing) if needed.

Let me know if I can do something else.
