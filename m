From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nmap fails on darwin: liblinear.so.5 not loaded
Date: Fri, 09 Aug 2024 20:30:18 +0000
Message-ID: <333530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333530
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Trying to run `nmap` doesn't work at all and fails with:
``` console
$ nmap
dyld[8893]: Library not loaded: 'liblinear.so.5'
  Referenced from: '/nix/store/p395y4bkw2hdl1jlxv4wh0il95k7ijma-nmap-7.95/bin/nmap'
  Reason: tried: 'liblinear.so.5' (no such file), '/Users/user/.nix-profile/lib/liblinear.so.5' (no such file), '/Users/user/liblinear.so.5' (no such file), '/Users/user/.nix-profile/lib/liblinear.so.5' (no such file)
fish: Job 1, 'nmap' terminated by signal SIGABRT (Abort)
```
`otool -L (which nmap)` displays:
```console
/Users/user/.nix-profile/bin/nmap:
	/nix/store/nkmqnn4ank22nzc4z3lhazm0j6n6y3jv-pcre2-10.44/lib/libpcre2-8.0.dylib (compatibility version 14.0.0, current version 14.0.0)
	/nix/store/9ablgkrw4lizc92z0fb3blcb848ls3qd-libpcap-1.10.4/lib/libpcap.A.dylib (compatibility version 1.0.0, current version 1.10.4)
	/nix/store/2pig8rig70dad93q2hp817yrv7vqyfa3-libssh2-1.11.0/lib/libssh2.1.dylib (compatibility version 2.0.0, current version 2.1.0)
	/nix/store/bhvcy3cdf0xmkslzxdjvyamj5f4p9jik-openssl-3.0.14/lib/libssl.3.dylib (compatibility version 3.0.0, current version 3.0.0)
	/nix/store/bhvcy3cdf0xmkslzxdjvyamj5f4p9jik-openssl-3.0.14/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
	/nix/store/m18ws6wjigx63y6gxkhd87kqn1h2fjcs-zlib-1.3.1/lib/libz.dylib (compatibility version 1.0.0, current version 1.3.1)
	liblinear.so.5 (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/xjk58y0qbazwmkwk5azxraqfrcjr1gr6-lua-5.4.6/lib/liblua.5.4.6.dylib (compatibility version 5.4.6, current version 5.4.6)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
	/nix/store/s6lrjvwkj64xfq1vkcaaysb3isgpzwcl-libcxx-16.0.6/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
```
A temporary workaround is to install liblinear from homebrew and rename it to `liblinear.so.5`.

nixpkgs f3834de3782b82bfc666abf664f946d0e7d1f116 (unstable)

### Notify maintainers

@thoughtpolice @fpletz

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - nixpkgs: `/nix/store/f5ykynf933aab7nd1arqz6dm79hdh91q-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333530
