From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlx-overlay-s: add required libraries
Date: Sun, 18 Aug 2024 17:17:49 +0000
Message-ID: <335597.c2295331156@nixpkgs.nixlore.dev>
In-Reply-To: <335597@nixpkgs.nixlore.dev>
References: <335597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335597#issuecomment-2295331156
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like at least with SteamVR Beta 2.8.3, this additionally needs libuuid.so (Note that libGL/libEGL is only shown as missing because I ran it in an unwrapped environment):

```
ldd /home/scrumplex/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrclient.so
	linux-vdso.so.1 (0x00007e4525a4d000)
	libGL.so.1 => not found
	libEGL.so.1 => not found
	librt.so.1 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/librt.so.1 (0x00007e4525a42000)
	libuuid.so.1 => not found
	libdl.so.2 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libdl.so.2 (0x00007e4525a3d000)
	/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007e4525a4f000)
	libpthread.so.0 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libpthread.so.0 (0x00007e4525a36000)
	libm.so.6 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libm.so.6 (0x00007e452511a000)
	libc.so.6 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6 (0x00007e4524f23000)
```

`wlx-overlay-s --openvr` with strace
```
openat(AT_FDCWD, "/home/scrumplex/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrclient.so", O_RDONLY|O_CLOEXEC) = 6
read(6, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(6, {st_mode=S_IFREG|0755, st_size=10624064, ...}) = 0
mmap(NULL, 7786944, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 6, 0) = 0x766f67800000
mprotect(0x766f67f1a000, 4096, PROT_NONE) = 0
mmap(0x766f67f1b000, 212992, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 6, 0x71a000) = 0x766f67f1b000
mmap(0x766f67f4f000, 123328, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x766f67f4f000
close(6)                                = 0
openat(AT_FDCWD, "/nix/store/29m4aiz014s7wv0jfi7ky2p8wypbi7iw-pipewire-1.2.1-jack/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kx9pbw29jml0fgrpkb89f029w25qyxwc-xgcc-13.3.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kx9pbw29jml0fgrpkb89f029w25qyxwc-xgcc-13.3.0-libgcc/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc751375b0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kx9pbw29jml0fgrpkb89f029w25qyxwc-xgcc-13.3.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kx9pbw29jml0fgrpkb89f029w25qyxwc-xgcc-13.3.0-libgcc/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc751375b0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kx9pbw29jml0fgrpkb89f029w25qyxwc-xgcc-13.3.0-libgcc/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kx9pbw29jml0fgrpkb89f029w25qyxwc-xgcc-13.3.0-libgcc/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
munmap(0x766f67800000, 7786944)         = 0
write(2, "\33[38;5;208mWARN\33[0m [wlx_overlay"..., 109WARN [wlx_overlay_s::backend::openvr] Will not use OpenVR: Context init failed
) = 109
write(3, "WARN [wlx_overlay_s::backend::op"..., 79) = 79
write(2, "\33[38;5;196mERROR\33[0m [wlx_overla"..., 76ERROR [wlx_overlay_s] No more backends to try
) = 76
write(3, "ERROR [wlx_overlay_s] No more ba"..., 46) = 46
sigaltstack({ss_sp=NULL, ss_flags=SS_DISABLE, ss_size=8192}, NULL) = 0
munmap(0x766f78f16000, 12288)           = 0
getpid()                                = 372876
getpid()                                = 372876
exit_group(0)                           = ?
+++ exited with 0 +++
```
