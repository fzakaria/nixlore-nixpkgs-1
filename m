From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.dbus_cplusplus
Date: Wed, 27 Dec 2023 23:21:13 +0000
Message-ID: <277198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277198
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build .#pkgsMusl.dbus_cplusplus`

### Build log
```
In file included from eventloop.cpp:31:
/nix/store/l7y8x40sch4gw1i5iqslqxrry6gz34np-musl-1.2.3-dev/include/sys/poll.h:1:2: warning: #warning redirecting incorrect #include <sys/poll.h> to <poll.h> [-Wcpp]
    1 | #warning redirecting incorrect #include <sys/poll.h> to <poll.h>
      |  ^~~~~~~
eventloop.cpp: In constructor ‘DBus::DefaultMutex::DefaultMutex(bool)’:
eventloop.cpp:88:32: error: ‘PTHREAD_RECURSIVE_MUTEX_INITIALIZER_NP’ was not declared in this scope; did you mean ‘PTHREAD_MUTEX_INITIALIZER’?
   88 |     pthread_mutex_t recmutex = PTHREAD_RECURSIVE_MUTEX_INITIALIZER_NP;
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                PTHREAD_MUTEX_INITIALIZER
make[3]: *** [Makefile:504: libdbus_c___1_la-eventloop.lo] Error 1
make[3]: Leaving directory '/build/libdbus-c++-0.9.0/src'
make[2]: *** [Makefile:609: all-recursive] Error 1
make[2]: Leaving directory '/build/libdbus-c++-0.9.0/src'
make[1]: *** [Makefile:404: all-recursive] Error 1
make[1]: Leaving directory '/build/libdbus-c++-0.9.0'
make: *** [Makefile:299: all] Error 2
```
[pkgsMusl.dbus_cplusplus.log](https://github.com/NixOS/nixpkgs/files/13782023/pkgsMusl.dbus_cplusplus.log)

### Additional context

![image](https://github.com/NixOS/nixpkgs/assets/5861043/db9614b2-54ac-4367-a8e8-b106bfbc2e0a)

### Notify maintainers

ping @goibhniu

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(intj): `""`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

# PR marking broken

* https://github.com/NixOS/nixpkgs/pull/277299

# References
* https://dbus-cplusplus.sourceforge.net/index.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277198
