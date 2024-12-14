From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [bug] `protonmail-desktop`: segfault on open
Date: Sat, 14 Dec 2024 10:38:13 +0000
Message-ID: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`protonmail-desktop` in unstable (1.6.0, but this also happened with 1.5.1 just before I updated my flake deps) segfaults when trying to open the app.

`strace` shows the package trying to read its .desktop file, failing, then trying to write it, and getting killed by SIGSEGV, but I'm not experienced in reading traces so I'm unsure if linked:
```strace
futex(0x1f800168ff8, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x1fc00050868, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x1fc00050818, FUTEX_WAKE_PRIVATE, 1) = 1
write(39, "\33[0m10:20:36.047 (protocol)\33[0m "..., 6410:20:36.047 (protocol) › Checking default mailto
) = 64
openat(AT_FDCWD, "/home/kjkent/.config/Proton Mail/logs/main.log", O_WRONLY|O_CREAT|O_APPEND|O_CLOEXEC, 0666) = 87
write(87, "[2024-12-14 10:20:36.047] [debug"..., 69) = 69
close(87)                               = 0
futex(0x1fc0005086c, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x1fc00050818, FUTEX_WAKE_PRIVATE, 1) = 1
openat(AT_FDCWD, "/home/kjkent/.config/Proton Mail/config.json", O_RDONLY|O_CLOEXEC) = 87
read(87, "{\n\t\"settings\": {\n\t\t\"spellChecker"..., 8192) = 328
read(87, "", 8192)                      = 0
close(87)                               = 0
futex(0x1fc0005086c, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x1fc00050818, FUTEX_WAKE_PRIVATE, 1) = 1
access("/usr/share/applications/proton-mail.desktop", F_OK) = -1 ENOENT (No such file or directory)
futex(0x1fc0005086c, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x1fc00050818, FUTEX_WAKE_PRIVATE, 1) = 1
write(36, "\33[31m10:20:36.054 (protocol)\33[0m"..., 7410:20:36.054 (protocol) › Missing proton-mail.desktop file
) = 74
openat(AT_FDCWD, "/home/kjkent/.config/Proton Mail/logs/main.log", O_WRONLY|O_CREAT|O_APPEND|O_CLOEXEC, 0666) = 87
write(87, "[2024-12-14 10:20:36.054] [error"..., 78) = 78
close(87)                               = 0
openat(AT_FDCWD, "/home/kjkent/.config/Proton Mail/config.json", O_RDONLY|O_CLOEXEC) = 87
read(87, "{\n\t\"settings\": {\n\t\t\"spellChecker"..., 8192) = 328
read(87, "", 8192)                      = 0
close(87)                               = 0
openat(AT_FDCWD, "/home/kjkent/.config/Proton Mail/config.json", O_RDONLY|O_CLOEXEC) = 87
read(87, "{\n\t\"settings\": {\n\t\t\"spellChecker"..., 8192) = 328
read(87, "", 8192)                      = 0
close(87)                               = 0
openat(AT_FDCWD, "/home/kjkent/.config/Proton Mail/config.json", O_RDONLY|O_CLOEXEC) = 87
read(87, "{\n\t\"settings\": {\n\t\t\"spellChecker"..., 8192) = 328
read(87, "", 8192)                      = 0
close(87)                               = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x1ac} ---
gettid()                                = 8617
prctl(PR_GET_DUMPABLE)                  = 1 (SUID_DUMP_USER)
prctl(PR_SET_PTRACER, 8645)             = 0
rt_sigprocmask(SIG_BLOCK, [CONT], [SEGV], 8) = 0
sendmsg(38, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\0\0\1\0\0\0\350X\261`\tq\0\0\10&\34\0\370\1\0\0\0\0\0\0\0\0\0\0"..., iov_len=40}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 40
rt_sigtimedwait([CONT], {si_signo=SIGCONT, si_code=SI_TKILL, si_pid=8645, si_uid=1000}, {tv_sec=5, tv_nsec=0}, 8) = 18 (SIGCONT)
rt_sigprocmask(SIG_SETMASK, [SEGV], NULL, 8) = 0
futex(0x1f8001c2630, FUTEX_WAKE_PRIVATE, 2147483647) = 0
rt_sigaction(SIGSEGV, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x71096dced620}, NULL, 8) = 0
getpid()                                = 8617
gettid()                                = 8617
rt_tgsigqueueinfo(8617, 8617, SIGSEGV, {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x1ac}) = 0
rt_sigreturn({mask=[]})                 = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x1ac} ---
+++ killed by SIGSEGV (core dumped) +++
```
looking at `~/.config/"Proton Mail"/logs/main.log`, the missing .desktop file is the only error flagged at the time of crash:
```log
[2024-12-14 10:20:36.054] [error] (protocol) Missing proton-mail.desktop file
```
Reverting to package ver 1.0.6 in nixos-24.11 resolves the crash.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run nixos unstable with protonmail-desktop installed
2. Open protonmail-desktop (nothing visible happens)
3. run `strace

## Expected behavior

protonmail-desktop opens without crashing

## Notify maintainers

@SebTM @matteo-pacini @rsniezek

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365156
