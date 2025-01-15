From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us on nix-os unstable won't launch and maxes out system memory usage
Date: Wed, 15 Jan 2025 16:47:24 +0000
Message-ID: <371488.c2593430177@nixpkgs.nixlore.dev>
In-Reply-To: <371488@nixpkgs.nixlore.dev>
References: <371488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371488#issuecomment-2593430177
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following definition on nixpkgs-unstable:
```
let
  version = "6.3.5.6065";
in
prev.zoom-us.overrideAttrs (prevAttrs: {
  inherit version;
  src = final.fetchurl {
    url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
    hash = "sha256-JOkQsiYWcVq3LoMI2LyMZ1YXBtiAf612T2bdbduqry8=";
  };
});
```
Using strace:
```
strace -f result/bin/zoom-us
```
This resulted in the following tail of logs:

strace log
```
...
[pid 442309] openat(AT_FDCWD, "/nix/store/d3f1wmm4g9g9cwfhlyqb8l0jzwa3r5am-pulseaudio-17.0/share/locale/en_US.UTF-8/LC_MESSAGES/pulseaudio.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 442309] openat(AT_FDCWD, "/nix/store/d3f1wmm4g9g9cwfhlyqb8l0jzwa3r5am-pulseaudio-17.0/share/locale/en_US.utf8/LC_MESSAGES/pulseaudio.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 442309] openat(AT_FDCWD, "/nix/store/d3f1wmm4g9g9cwfhlyqb8l0jzwa3r5am-pulseaudio-17.0/share/locale/en_US/LC_MESSAGES/pulseaudio.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 442309] openat(AT_FDCWD, "/nix/store/d3f1wmm4g9g9cwfhlyqb8l0jzwa3r5am-pulseaudio-17.0/share/locale/en.UTF-8/LC_MESSAGES/pulseaudio.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 442309] openat(AT_FDCWD, "/nix/store/d3f1wmm4g9g9cwfhlyqb8l0jzwa3r5am-pulseaudio-17.0/share/locale/en.utf8/LC_MESSAGES/pulseaudio.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 442309] openat(AT_FDCWD, "/nix/store/d3f1wmm4g9g9cwfhlyqb8l0jzwa3r5am-pulseaudio-17.0/share/locale/en/LC_MESSAGES/pulseaudio.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 442309] fstat(1, {st_mode=S_IFIFO|0600, st_size=0, ...}) = 0
[pid 442309] write(1, "pacmd 17.0\nCompiled with libpuls"..., 69) = 69
[pid 442309] exit_group(0 <unfinished ...>
[pid 442307] <... poll resumed>)        = 1 ([{fd=3, revents=POLLIN}])
[pid 442309] <... exit_group resumed>)  = ?
[pid 442307] read(3, "pacmd 17.0\nCompiled with libpuls"..., 4096) = 69
[pid 442307] poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}, {fd=5, events=POLLIN|POLLERR|POLLHUP}], 2, -1) = 2 ([{fd=3, revents=POLLHUP}, {fd=5, revents=POLLHUP}])
[pid 442309] +++ exited with 0 +++
[pid 442307] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=442309, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
[pid 442307] read(3, "", 4096)          = 0
[pid 442307] close(3)                   = 0
[pid 442307] read(5, "", 4096)          = 0
[pid 442307] close(5)                   = 0
[pid 442307] wait4(442309, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 442309
[pid 442307] brk(0x5594d7519000)        = 0x5594d7519000
[pid 442307] mmap(NULL, 28254208, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f4eb0e000
[pid 442307] mmap(NULL, 28504064, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f4cfdf000
[pid 442307] mmap(NULL, 27742208, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f4b56a000
[pid 442307] mmap(NULL, 28327936, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f49a66000
[pid 442307] mmap(NULL, 28639232, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f47f16000
[pid 442307] mmap(NULL, 28016640, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f4645e000
[pid 442307] mmap(NULL, 28467200, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f44938000
[pid 442307] mmap(NULL, 28704768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f42dd8000
[pid 442307] mmap(NULL, 28360704, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f412cc000
[pid 442307] mmap(NULL, 27742208, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f3f857000
[pid 442307] mmap(NULL, 28327936, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f3dd53000
[pid 442307] mmap(NULL, 28639232, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f3c203000
[pid 442307] mmap(NULL, 28016640, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f3a74b000
[pid 442307] mmap(NULL, 28467200, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f38c25000
[pid 442307] mmap(NULL, 28704768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f370c5000
[pid 442307] mmap(NULL, 28360704, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f355b9000
[pid 442307] munmap(0x7f7f412cc000, 28360704) = 0
[pid 442307] munmap(0x7f7f42dd8000, 28704768) = 0
[pid 442307] munmap(0x7f7f44938000, 28467200) = 0
[pid 442307] munmap(0x7f7f4645e000, 28016640) = 0
[pid 442307] munmap(0x7f7f47f16000, 28639232) = 0
[pid 442307] munmap(0x7f7f49a66000, 28327936) = 0
[pid 442307] munmap(0x7f7f4b56a000, 27742208) = 0
[pid 442307] mmap(NULL, 28737536, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f7f4b477000
[pid 442307] brk(0x5594d8ff6000)        = 0x5594d8ff6000
[pid 442307] brk(0x5594daad7000)        = 0x5594daad7000
[pid 442307] brk(0x5594dc5c0000)        = 0x5594dc5c0000
[pid 442307] brk(0x5594de0a1000)        = 0x5594de0a1000
[pid 442307] brk(0x5594dfb9c000)        = 0x5594dfb9c000
[pid 442307] brk(0x5594e1696000)        = 0x5594e1696000
[pid 442307] brk(0x5594e3134000)        = 0x5594e3134000
```
I guess the many `mmap` and `brk` are part of the memory leaking. Right before the `brk` the following happens:
```
[pid 442307] read(3, "pacmd 17.0\nCompiled with libpuls"..., 4096) = 69
```
It seems to be doing something with parsing(?) the output of `/nix/store/d3f1wmm4g9g9cwfhlyqb8l0jzwa3r5am-pulseaudio-17.0/bin/pacmd --version`. The full output of that command is:
```
pacmd 17.0
Compiled with libpulse 17.0.0
Linked with libpulse 17.0.0
```
I'm not really sure whether this is related. It seems strange that this is the last thing it checks and then mmap a whole bunch of memory.

---
EDIT: Some more investigation.

Relevant strace for working version:
```
484778 wait4(484780, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 484780
484778 pipe2([3<pipe:[2511073]>, 4<pipe:[2511073]>], O_CLOEXEC) = 0
484778 prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1073741816, rlim_max=1073741816}) = 0
484778 prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1073741816, rlim_max=1073741816}) = 0
484778 mmap(NULL, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7f4592ac5000
```
Relevant strace for new version:
```
489330 wait4(489334, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 489334
489330 brk(0x5617f883b000)              = 0x5617f883b000
489330 mmap(NULL, 28254208, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f179670e000
489330 mmap(NULL, 28504064, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f1794bdf000
489330 mmap(NULL, 27742208, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f179316a000
...
```
`wait4` is here the syscall to wait for the `pacmd --version` command to exit. This happens for both versions. Right thereafter one will `pipe2`, `prlimit64`, `mmap` with usual values.
However, the new version will `brk` and `mmap` with a large chunk of memory (~28MB) a whole bunch of times. `brk` is called indefinitely.

Seems like a bug in the newer versions of Zoom? But no idea why this doesn't happen on other distros.
