From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-vscode.cpptools fails with Error: EROFS: read-only file system, chmod
Date: Wed, 22 May 2024 19:53:13 +0000
Message-ID: <311425.c2125635705@nixpkgs.nixlore.dev>
In-Reply-To: <311425@nixpkgs.nixlore.dev>
References: <311425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311425#issuecomment-2125635705
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After changing the permission of `libc.so` this is what I get:

```console
[nix-shell:~/nixpkgs]$ strace ./result/share/vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv 
execve("./result/share/vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv", ["./result/share/vscode/extensions"...], 0x7ffc03370bc0 /* 146 vars */) = 0
brk(NULL)                               = 0x15e2000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fdd7a26d000
readlinkat(AT_FDCWD, "/proc/self/exe", "/nix/store/qsmy2dq2mnl1wfp2h414z"..., 4096) = 146
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qsmy2dq2mnl1wfp2h414zsiyrhcay6b5-vscode-extension-ms-vscode-cpptools-1.20.5/share/vscode/extensions/ms-vscode.cpptools/bin/glibc-hwcaps/x86-64-v3/libc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qsmy2dq2mnl1wfp2h414zsiyrhcay6b5-vscode-extension-ms-vscode-cpptools-1.20.5/share/vscode/extensions/ms-vscode.cpptools/bin/glibc-hwcaps/x86-64-v3/", 0x7ffff4ed4800, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qsmy2dq2mnl1wfp2h414zsiyrhcay6b5-vscode-extension-ms-vscode-cpptools-1.20.5/share/vscode/extensions/ms-vscode.cpptools/bin/glibc-hwcaps/x86-64-v2/libc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qsmy2dq2mnl1wfp2h414zsiyrhcay6b5-vscode-extension-ms-vscode-cpptools-1.20.5/share/vscode/extensions/ms-vscode.cpptools/bin/glibc-hwcaps/x86-64-v2/", 0x7ffff4ed4800, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qsmy2dq2mnl1wfp2h414zsiyrhcay6b5-vscode-extension-ms-vscode-cpptools-1.20.5/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\233\305\5\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=835064, ...}) = 0
mmap(NULL, 708832, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fdd7a1bf000
mmap(0x7fdd7a268000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa8000) = 0x7fdd7a268000
mmap(0x7fdd7a26a000, 8416, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fdd7a26a000
close(3)                                = 0
arch_prctl(ARCH_SET_FS, 0x7fdd7a26e380) = 0
set_tid_address(0x7fdd7a26e650)         = 17337
set_robust_list(0x7fdd7a26e660, 24)     = 0
rseq(0x7fdd7a26eca0, 0x20, 0, 0x53053053) = 0
mprotect(0x7fdd7a268000, 4096, PROT_READ) = 0
mprotect(0x1027000, 36864, PROT_READ)   = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault (core dumped)
```

If instead I run `cpptool-srv` through `libc.so` manually I make some progress (it's looking for `.conan/` in my home directory) and it exits.

```console
[nix-shell:~/nixpkgs]$ strace ./result/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so ./result/share/vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv /home/jkolb/blah/
execve("./result/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so", ["./result/share/vscode/extensions"..., "./result/share/vscode/extensions"..., "/home/jkolb/blah/"], 0x7ffe307d1500 /* 146 vars */) = 0
arch_prctl(ARCH_SET_FS, 0x7fd3c10acb88) = 0
set_tid_address(0x7fd3c10acff8)         = 19664
open("./result/share/vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv", O_RDONLY|O_LARGEFILE) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\2\0>\0\1\0\0\0\376qd\0\0\0\0\0"..., 960) = 960
mmap(0x3ff000, 17502208, PROT_READ|PROT_WRITE, MAP_PRIVATE, 3, 0) = 0x3ff000
mmap(0x400000, 12742656, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED, 3, 0x1000) = 0x400000
mmap(0x1027000, 4755456, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0xc27000) = 0x1027000
mmap(0x108c000, 4341760, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x108c000
close(3)                                = 0
brk(NULL)                               = 0x555557156000
brk(0x555557158000)                     = 0x555557158000
mmap(0x555557156000, 4096, PROT_NONE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x555557156000
mprotect(0x7fd3c10a9000, 4096, PROT_READ) = 0
mprotect(0x1027000, 36864, PROT_READ)   = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0fff000
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0ffe000
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0ffd000
sched_getaffinity(0, 128, [0 1 2 3])    = 16
rt_sigprocmask(SIG_UNBLOCK, [RT_1 RT_2], NULL, 8) = 0
membarrier(MEMBARRIER_CMD_REGISTER_PRIVATE_EXPEDITED, 0) = 0
mmap(NULL, 1060864, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0efa000
mprotect(0x7fd3c0efc000, 1052672, PROT_READ|PROT_WRITE) = 0
rt_sigprocmask(SIG_BLOCK, ~[RTMIN RT_1 RT_2], [], 8) = 0
clone(child_stack=0x7fd3c0ffcac8, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID|0x400000, parent_tid=[19665], tls=0x7fd3c0ffcb38, child_tidptr=0x7fd3c10acff8) = 19665
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0ef9000
mmap(NULL, 1060864, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0df6000
mprotect(0x7fd3c0df8000, 1052672, PROT_READ|PROT_WRITE) = 0
rt_sigprocmask(SIG_BLOCK, ~[RTMIN RT_1 RT_2], [], 8) = 0
clone(child_stack=0x7fd3c0ef8ac8, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID|0x400000, parent_tid=[19666], tls=0x7fd3c0ef8b38, child_tidptr=0x7fd3c10acff8) = 19666
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
mmap(NULL, 1060864, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0cf3000
mprotect(0x7fd3c0cf5000, 1052672, PROT_READ|PROT_WRITE) = 0
rt_sigprocmask(SIG_BLOCK, ~[RTMIN RT_1 RT_2], [], 8) = 0
clone(child_stack=0x7fd3c0df5ac8, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID|0x400000, parent_tid=[19667], tls=0x7fd3c0df5b38, child_tidptr=0x7fd3c10acff8) = 19667
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
mmap(NULL, 1060864, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0bf0000
mprotect(0x7fd3c0bf2000, 1052672, PROT_READ|PROT_WRITE) = 0
rt_sigprocmask(SIG_BLOCK, ~[RTMIN RT_1 RT_2], [], 8) = 0
clone(child_stack=0x7fd3c0cf2ac8, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID|0x400000, parent_tid=[19668], tls=0x7fd3c0cf2b38, child_tidptr=0x7fd3c10acff8) = 19668
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
futex(0x14a1934, FUTEX_WAKE_PRIVATE, 1) = 1
mmap(NULL, 1060864, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0aed000
mprotect(0x7fd3c0aef000, 1052672, PROT_READ|PROT_WRITE) = 0
rt_sigprocmask(SIG_BLOCK, ~[RTMIN RT_1 RT_2], [], 8) = 0
clone(child_stack=0x7fd3c0befac8, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID|0x400000, parent_tid=[19669], tls=0x7fd3c0befb38, child_tidptr=0x7fd3c10acff8) = 19669
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
mmap(NULL, 73728, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0adb000
rt_sigaction(SIGPIPE, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fd3c104af2a}, NULL, 8) = 0
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) = 3
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd3c0ada000
ioctl(3, TIOCGWINSZ, 0x7ffe27a18bc8)    = -1 ENOTTY (Inappropriate ioctl for device)
dup2(3, 2)                              = 2
close(3)                                = 0
munmap(0x7fd3c0ada000, 4096)            = 0
stat("/home/jkolb/.conan", 0x7ffe27a179d0) = -1 ENOENT (No such file or directory)
futex(0x7fd3c0ffc974, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x14a1934, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x7ffe27a18c24, FUTEX_WAIT_PRIVATE, 2, NULL) = 0
munmap(0x7fd3c0aed000, 1060864)         = 0
munmap(0x7fd3c0ef9000, 4096)            = 0
exit_group(1)                           = ?
+++ exited with 1 +++
```
