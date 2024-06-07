From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qq: 3.2.8 -> 3.2.9
Date: Fri, 07 Jun 2024 11:43:06 +0000
Message-ID: <317992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317992
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

update qq 3.2.8->3.2.9

libssh should be loaded before libcurl, or it won't find symbol libssh2_session_set_read_timeout correctly.

So libssh was added to LD_PRELOAD

libpulseaudio is added to dependencies as well for QQ calling supporting.

libssh error:
```
Error: /nix/store/36kr91f8s509z2r8hqvpayw5bqyqgyzr-curl-8.7.1/lib/libcurl.so.4: undefined symbol: libssh2_session_set_read_timeout
    at 26274 (evalmachine.<anonymous>)
    at s (evalmachine.<anonymous>)
    at 67024 (evalmachine.<anonymous>)
    at s (evalmachine.<anonymous>)
    at o (evalmachine.<anonymous>)
    at get session [as session] (evalmachine.<anonymous>)
    at get ntSession [as ntSession] (evalmachine.<anonymous>)
    at 25884 (evalmachine.<anonymous>)
    at s (evalmachine.<anonymous>)
    at 92103 (evalmachine.<anonymous>)

```
/nix/store/36kr91f8s509z2r8hqvpayw5bqyqgyzr-curl-8.7.1/lib/libcurl.so.4 linked /nix/store/vrqy1mn0nw6g6y0w22gipbspknnwr9q5-libssh2-1.11.0/lib/libssh2.so.1
```
ldd /nix/store/36kr91f8s509z2r8hqvpayw5bqyqgyzr-curl-8.7.1/lib/libcurl.so.4                                                                                        130 ↵
	linux-vdso.so.1 (0x00007f13abcd2000)
	libnghttp2.so.14 => /nix/store/kw1nc4sg6hp550z8g8pdjb3d3ixz4m3l-nghttp2-1.61.0-lib/lib/libnghttp2.so.14 (0x00007f13abbd7000)
	libidn2.so.0 => /nix/store/ic63ay0py10fyryaw7345k4ps32da33w-libidn2-2.3.7/lib/libidn2.so.0 (0x00007f13abba6000)
	libssh2.so.1 => /nix/store/vrqy1mn0nw6g6y0w22gipbspknnwr9q5-libssh2-1.11.0/lib/libssh2.so.1 (0x00007f13abb60000)
	libpsl.so.5 => /nix/store/2vqgx0si98m8c3yd2fhspmikavf3nvmd-libpsl-0.21.5/lib/libpsl.so.5 (0x00007f13abb4a000)
	libssl.so.3 => /nix/store/gp504m4dvw5k2pdx6pccf1km79fkcwgf-openssl-3.0.13/lib/libssl.so.3 (0x00007f13aba9c000)
	libcrypto.so.3 => /nix/store/gp504m4dvw5k2pdx6pccf1km79fkcwgf-openssl-3.0.13/lib/libcrypto.so.3 (0x00007f13ab600000)
	libgssapi_krb5.so.2 => /nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libgssapi_krb5.so.2 (0x00007f13ab5ac000)
	libzstd.so.1 => /nix/store/by853zqacqy647v0z7l70xm77xl9ifal-zstd-1.5.6/lib/libzstd.so.1 (0x00007f13ab4da000)
	libbrotlidec.so.1 => /nix/store/jpjmh2325b6k3svvsmhj57wqlph9srdx-brotli-1.1.0-lib/lib/libbrotlidec.so.1 (0x00007f13aba8c000)
	libz.so.1 => /nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib/libz.so.1 (0x00007f13ab4bc000)
	libc.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6 (0x00007f13ab2cf000)
	libunistring.so.5 => /nix/store/yfp7dr8m7zi7kxk49wd714gwvhb105hf-libunistring-1.1/lib/libunistring.so.5 (0x00007f13ab11e000)
	libdl.so.2 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libdl.so.2 (0x00007f13aba85000)
	libpthread.so.0 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libpthread.so.0 (0x00007f13aba80000)
	libkrb5.so.3 => /nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libkrb5.so.3 (0x00007f13ab047000)
	libk5crypto.so.3 => /nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libk5crypto.so.3 (0x00007f13ab018000)
	libcom_err.so.3 => /nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libcom_err.so.3 (0x00007f13ab011000)
	libkrb5support.so.0 => /nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libkrb5support.so.0 (0x00007f13ab001000)
	libkeyutils.so.1 => /nix/store/0vcrqaqf5sk158xy77mcl52374c1dlbi-keyutils-1.6.3-lib/lib/libkeyutils.so.1 (0x00007f13aaffa000)
	libresolv.so.2 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libresolv.so.2 (0x00007f13aafe9000)
	libm.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6 (0x00007f13aaf06000)
	libbrotlicommon.so.1 => /nix/store/jpjmh2325b6k3svvsmhj57wqlph9srdx-brotli-1.1.0-lib/lib/libbrotlicommon.so.1 (0x00007f13aaee3000)
	/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007f13abcd4000)
```
That symbol is at libssh2.so.1
```
$ strings /nix/store/vrqy1mn0nw6g6y0w22gipbspknnwr9q5-libssh2-1.11.0/lib/libssh2.so.1 | grep libssh2_session_set_read_timeout                                          1 ↵
libssh2_session_set_read_timeout
libssh2_session_set_read_timeout
```
After adding LD_PRELOAD, the problem was solved. I wonder if there are better solutions to this problem.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/317992
base-commit: dfec583872cf7ae087a5ff8659e6480798f16ba9
