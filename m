From: "noggynoggy" <noggynoggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: noto-fonts-color-emoji (python311Packages.brotlipy)
Date: Sun, 21 Jul 2024 14:56:32 +0000
Message-ID: <328929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328929
X-GitHub-Login: noggynoggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `sudo nixos-rebuild switch --flake .#hostname` with `pkgs = import nixpkgs {};` in the config ([config used](https://git.nx2.site/nx2/dotfiles/src/commit/dffd47fa94aa3169bc40aed501012bb41f696744/flake.nix#L49))


### Build log

```
error: builder for '/nix/store/zmc1rwraqz5yk8h59c2rkm2bsyi00drn-python3.11-brotlipy-0.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > creating build/temp.linux-x86_64-cpython-311/build/temp.linux-x86_64-cpython-311
       > gcc -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/i5lrswq5mg2i2aljpw35sma87idq3d7s-libxcrypt-4.4.36/include -fPIC -Ilibbrotli -Ilibbrotli/include -I/nix/store/slyq4a5c0vrng83y8ng4kq2pa6x85np0-python3-3.11.9/include/python3.11 -c build/temp.linux-x86_64-cpython-311/_brotli.c -o build/temp.linux-x86_64-cpython-311/build/temp.linux-x86_64-cpython-311/_brotli.o
       > creating build/lib.linux-x86_64-cpython-311
       > creating build/lib.linux-x86_64-cpython-311/brotli
       > gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/i5lrswq5mg2i2aljpw35sma87idq3d7s-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.4.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k8mqmpby1i5i50vayix3gc5qzi06y9ma-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib -L/nix/store/i5lrswq5mg2i2aljpw35sma87idq3d7s-libxcrypt-4.4.36/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.4.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/k8mqmpby1i5i50vayix3gc5qzi06y9ma-tzdata-2024a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib build/temp.linux-x86_64-cpython-311/build/temp.linux-x86_64-cpython-311/_brotli.o -L/nix/store/slyq4a5c0vrng83y8ng4kq2pa6x85np0-python3-3.11.9/lib -Lbuild/temp.linux-x86_64-cpython-311 -llibbrotli -lstdc++ -llibbrotli -o build/lib.linux-x86_64-cpython-311/brotli/_brotli.abi3.so
       > /nix/store/bfhcdsrgpq5qsifizkfw7q76hhcjpqn2-binutils-2.41/bin/ld: cannot find -llibbrotli: No such file or directory
       > /nix/store/bfhcdsrgpq5qsifizkfw7q76hhcjpqn2-binutils-2.41/bin/ld: cannot find -llibbrotli: No such file or directory
       > collect2: error: ld returned 1 exit status
       > error: command '/nix/store/j1bhwjzi56w6v81q1rbvrk5b4kysknd8-gcc-wrapper-13.2.0/bin/gcc' failed with exit code 1
       > /nix/store/m165kv9lrqjdrbxc01abid0rrfjgc12g-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/zmc1rwraqz5yk8h59c2rkm2bsyi00drn-python3.11-brotlipy-0.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/hrnpij7c9cb2vm2b6k549ld65ni5rxw0-python3-3.11.9-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/im7nfg1c61vsbq05w3spyqrbsixvy142-noto-fonts-color-emoji-2.042.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nrczl8x60kglvzjxqx5d67q9jq702q1g-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/digzfbssd8lbqazxm84lbfhgds6b5zfs-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/07jgh1nky3cjfs2hzl3c041zifap6f5c-fontconfig-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-tuigreet-0.9.0.drv-1/build/source/target/x86_64-unknown-linux-gnu/release/deps': Directory not empty
error: 1 dependencies of derivation '/nix/store/g88zfdsm3bgc242q6j6a0x911dl9sqvp-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-cargo-c-0.9.31.drv-1/build/cargo-c-0.9.31+cargo-0.78.0.tar.gz/target': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-spidermonkey-115.9.1.drv-1/build/firefox-115.9.1/gfx': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-rustc-1.77.2.drv-1/build/rustc-1.77.2-src/vendor/tikv-jemalloc-sys': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-clang-17.0.6.drv-2/build/clang-src-17.0.6/clang': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-rustfmt-nightly-1.77.2.drv-1/build/rustc-1.77.2-src/vendor/icu_locid': Directory not empty
error: 1 dependencies of derivation '/nix/store/q29ln3lpfbhs03dmf9m6hgk0r5gh8w1j-nixos-system-NxNORTH-24.05.20240719.0c53b6b.drv' failed to build
```

### Additional context

`noto-fonts-color-emoji` is defined in `fontconfig-default-fonts.nix` (?) by default, so I cannot build my system right now at all as far as I know. `nix-shell -p noto-fonts-color-emoji` does work. 

### Notify maintainers

@nbraud 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.20240719.0c53b6b`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/328929
