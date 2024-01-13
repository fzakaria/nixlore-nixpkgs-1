From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.systemd
Date: Sat, 13 Jan 2024 14:00:08 +0000
Message-ID: <280738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280738
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#pkgsMusl.systemd

Note: Requires a cherry-pick ([0b9653816fd556a127b0b9600f7f67cf34de40e5](https://github.com/NixOS/nixpkgs/commit/b4ac0c8d9863b80b5fa7086c7be30a975e0ff4fa)) from staging for openexr-2.5.8. (Unless commit has already reached master.)

### Build log
```
1039/1596] Compiling C object systemd-coredump.p/src_coredump_coredump.c.o
In file included from ../src/basic/macro.h:446,
                 from ../src/shared/acl-util.h:15,
                 from ../src/coredump/coredump.c:16:
../src/coredump/coredump.c: In function ‘grant_user_access’:
../src/basic/errno-util.h:22:67: warning: pointer/integer type mismatch in conditional expression
   22 | #define STRERROR_OR_EOF(errnum) ((errnum) != 0 ? STRERROR(errnum) : "Unexpected EOF")
      |                                                                   ^
../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
  214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
      |                                                                                      ^~~~~~~~~~~
../src/basic/log.h:253:41: note: in expansion of macro ‘log_full_errno’
  253 | #define log_warning_errno(error, ...)   log_full_errno(LOG_WARNING, error, __VA_ARGS__)
      |                                         ^~~~~~~~~~~~~~
../src/coredump/coredump.c:368:24: note: in expansion of macro ‘log_warning_errno’
  368 |                 return log_warning_errno(errno_or_else(EIO),
      |                        ^~~~~~~~~~~~~~~~~
../src/coredump/coredump.c:369:82: note: in expansion of macro ‘STRERROR_OR_EOF’
  369 |                                          "Failed to pread from coredump fd: %s", STRERROR_OR_EOF(errno));
      |                                                                                  ^~~~~~~~~~~~~~~
```
[Log file](https://github.com/NixOS/nixpkgs/files/13928168/systemd-musl.txt)

### Additional context

* Git bisect: 6008246790d4b3eb27c02d3a9b9424b91f55a8b4
  - systemd: disable NSCD when DNSSEC validation is disabled in timesyncd

This patch breaks systemd for musl. And builds fine when wrapped with:

> ] ++ lib.optional (!stdenv.hostPlatform.isMusl) [
>   ./0020-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
> ]

So I ***NAIVELY*** suggest to just disable it for musl?

Proposed PR: #281068

### Notify maintainers

@flokli @kloenk @yu-re-ka @risicle

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280738
