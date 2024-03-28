From: "iwinux" <iwinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncdu on Darwin unexpectedly depends on zig as runtime input
Date: Thu, 28 Mar 2024 07:45:24 +0000
Message-ID: <299680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299680
X-GitHub-Login: iwinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On macOS, ncdu depends on zig (the compiler) as runtime input, which bloats the closure size over 600MB.

```console
$ nix path-info --recursive /nix/store/dsj53b052dlxpi9r14ns6qzd9garny65-ncdu-2.3
/nix/store/1bmdhpcyl3v0csp9qaxcgba6msn9ikhz-ncurses-6.4
/nix/store/5vxnm68mfnf34cjpf5brj3lg1ffd4k1d-zlib-1.3.1
/nix/store/y95amj87xavs2a7x24ir390hxk3ii922-libcxxabi-16.0.6
/nix/store/hi4fialjfb9wd2f5al4vpzlyh8dz38fz-libcxx-16.0.6
/nix/store/hx90cddimxf9j93mynvkynjzxdiwqs5z-libiconv-50
/nix/store/l42hlw1k4szqrj3r9dyfwqc6mszb2is8-libxml2-2.12.4
/nix/store/m0xglhw9hx07ismjsk9r34ffbdf3m1wr-libffi-3.4.4
/nix/store/399830fp5wclxafag61izx7dz14il1fq-llvm-16.0.6-lib
/nix/store/5lij8hj3wxkfvs7z3sshmfhf2xfw7nbc-gmp-with-cxx-6.3.0
/nix/store/aacafvhpd3zpr38fnijl652q1qyhgi3p-libobjc-11.0.0
/nix/store/gj34q9f5lmpwb5f97x43qgbn3h96m1xm-compiler-rt-libc-16.0.6
/nix/store/qpd69yfix5psmsbv251ky18mc1lxnx70-coreutils-9.4
/nix/store/jdcras9fpriayy669zl3c4wbqr5gvspz-zig-0.11.0
/nix/store/dsj53b052dlxpi9r14ns6qzd9garny65-ncdu-2.3
```

### Steps To Reproduce

Compare the following 3 Hydra builds:

1. https://hydra.nixos.org/build/239218939 - Darwin / 2023-10-23 / normal
2. https://hydra.nixos.org/build/249003608 - Darwin / 2024-02-10 / bloated
3. https://hydra.nixos.org/build/249159072 - Linux / 2024-02-10 / normal

### Expected behavior

It should not depends on zig as runtime input.

### Notify maintainers

@pSub / @rodrgz

### Metadata

```console
$ nix run nixpkgs#nix-info
system: "aarch64-darwin", multi-user?: no, version: nix-env (Nix) 2.18.1, nixpkgs: /nix/store/5x0f1clpr0bdk4vimxmsdw6dhn4q9mzh-source
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299680
