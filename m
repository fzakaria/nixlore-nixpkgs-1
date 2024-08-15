From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.gnu64.procmail
Date: Thu, 15 Aug 2024 17:43:23 +0000
Message-ID: <334916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334916
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsCross.gnu64.procmail` on aarch64

### Build log
```
Proceeding with kernel-locking-support tests in the background
Testing for const
Testing for volatile
Testing for prototypes
Testing for enum
Checking for POSIX and ANSI/ISO system include files
Checking for network/comsat/biff support
Testing for void*, size_t, off_t, pid_t, time_t, mode_t, uid_t & gid_t
Checking realloc implementation
Sorry, repeatedly reallocing is inefficient
Testing for WIFEXITED(), WIFSTOPPED(), WEXITSTATUS() & WSIGTERM()
Testing for various struct passwd members
Testing for memmove, strchr, strpbrk, strcspn, strtol, strstr,
	rename, setrgid, setegid, pow, opendir, mkdir, waitpid, fsync,
	ftruncate, strtod, strncasecmp, strerror, strlcat,
	memset, bzero, and _exit
Determining the maximum number of 16 byte arguments execv() takes
Whoeaaa!  This actually can't happen.
You have a look and see if you detect anything uncanny:
*******************************************************
_autotst.c: In function 'main':
_autotst.c:110:9: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
  110 |       { setgid(2);
      |         ^~~~~~~~~
_autotst.c:114:12: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
  114 |          { setuid(2);
      |            ^~~~~~~~~
_autotst.c:127:12: warning: ignoring return value of 'setegid' declared with attribute 'warn_unused_result' [-Wunused-result]
  127 |          { setegid(groups[i]);
      |            ^~~~~~~~~~~~~~~~~~
_autotst.c:145:6: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
  145 |      chown(argv[1],2,getegid());setuid(2);     /* adjust the directory first */
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
_autotst.c:145:33: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
  145 |      chown(argv[1],2,getegid());setuid(2);     /* adjust the directory first */
      |                                 ^~~~~~~~~
*******************************************************
I suggest you take a look at the definition of LDFLAGS*
in the Makefile before you try make again.
make[1]: *** [Makefile:124: ../autoconf.h] Error 1
make[1]: Leaving directory '/build/procmail-3.24/src'
make: *** [Makefile:155: autoconf.h] Error 2
```
### Additional context

Looks to be similar to #306096

### Notify maintainers

@gebner

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.05 (Uakari), 24.05.20240719.0c53b6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qszplw617r895nbcprgyj139c9a3r0xs-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334916
