From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pyuv
Date: Thu, 01 Aug 2024 08:01:06 +0000
Message-ID: <331474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331474
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Failed to build post system update
```
darwin-rebuild switch --flake ~/src/system-config/.# --show-trace
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. run darwin-rebuild switch --flake ~/src/system-config/.# --show-trace
2. ...
3. ...

### Expected behavior
System to update with the lated changes to python3.13 from python3.11
Error during update process.
```
warning: Git tree '/Users/mudrii/src/system-config' is dirty
building the system configuration...
warning: Git tree '/Users/mudrii/src/system-config' is dirty
error: builder for '/nix/store/x3vpgadlb8vc908pd2gyl4ld1mxmyg9x-python3.12-pyuv-1.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > clang-16: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
       > clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/y4jnf1smcbpw5sb2pnj1yih65jqbak7z-libxcrypt-4.4.36/include -D_LARGEFILE_SOURCE=1 -D_FILE_OFFSET_BITS=64 -D_DARWIN_USE_64_BIT_INODE=1 -D_DARWIN_UNLIMITED_SELECT=1 -I/nix/store/1sgajx2r3bkriyxzwsahhva63p08pmac-python3-3.12.4/include/python3.12 -Ideps/libuv/include -Ideps/libuv/src -c deps/libuv/src/unix/darwin-proctitle.c -o build/temp.macosx-11.0-arm64-cpython-312/deps/libuv/src/unix/darwin-proctitle.o
       > clang-16: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
       > deps/libuv/src/unix/darwin-proctitle.c:30:11: fatal error: 'ApplicationServices/ApplicationServices.h' file not found
       > # include <ApplicationServices/ApplicationServices.h>
       >           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 1 error generated.
       > error: command '/nix/store/wsgvg07q93xmaqp6ln58kzr75rg6jm40-clang-wrapper-16.0.6/bin/clang' failed with exit code 1
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/x3vpgadlb8vc908pd2gyl4ld1mxmyg9x-python3.12-pyuv-1.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/f67fs4igajb35pjifhw81rrdf8x7madi-python3.12-powerline-2.8.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mjj4mfhiz9w1r2jnnghyl2j2m19b8f05-hm_tmuxtmux.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k9s7zp5qhbf40jb4qm18v7gjx0cbk2i2-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hl80vyvisy4xx51kxbdai2804h7sdwcf-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zlhd8gwmqdi5cz4haqfr4gpkbhwq5x0p-activation-mudrii.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-typescript-language-server-4.3.3.drv-2/tmp.JqW1nfR2Bk/Library/Caches/Yarn/v6/npm-@typescript-eslint-scope-manager-6.21.0-ea8a9bfc8f1504a6ac5d59a6df308d3a0630a2b1/node_modules/@typescript-eslint/scope-manager/dist': Directory not empty
error (ignored): error: cannot unlink '/private/tmp/nix-build-tlrc-1.9.3.drv-3/tlrc-1.9.3-vendor.tar.gz/winapi-x86_64-pc-windows-gnu/lib': Directory not empty
error: 1 dependencies of derivation '/nix/store/hx11sksnn6xdni64rajaxydb2f4wl1n7-darwin-system-24.11.20240731.c3392ad+darwin4.7e08a9d.drv' failed to build
```
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331474
