From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `jetbrains.rider` for `aarch64-linux`
Date: Wed, 17 Jan 2024 01:09:54 +0000
Message-ID: <281432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281432
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `jetbrains.rider` for `aarch64-linux`
```sh
nix build --expr '(import (builtins.getFlake "github:nixos/nixpkgs/caed20c23ca6fda8e083b1deeb68c77b77f8ca6e") { config.allowUnfree = true; system = "aarch64-linux"; }).jetbrains.rider'
```
### Build log
```
setting RPATH to: /nix/store/imxkhh6mp1dhb9nqx8v0a0bh033lv4b6-gcc-12.3.0-lib/lib:/nix/store/lpa74kz2aj3g2rjgyfyxnz49yw262wky-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/7mbkq1ib0fmwz9pc310cqjk65s0lw0hl-rider-2023.3.2/rider/lib/pty4j/linux/aarch64/libpty.so
auto-patchelf: 4 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency liblzma.so.5 wanted by /nix/store/7mbkq1ib0fmwz9pc310cqjk65s0lw0hl-rider-2023.3.2/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/bin/lldb-server
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/7mbkq1ib0fmwz9pc310cqjk65s0lw0hl-rider-2023.3.2/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/liblldb.so
error: auto-patchelf could not satisfy dependency liblzma.so.5 wanted by /nix/store/7mbkq1ib0fmwz9pc310cqjk65s0lw0hl-rider-2023.3.2/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/liblldb.so
error: auto-patchelf could not satisfy dependency liblzma.so.5 wanted by /nix/store/7mbkq1ib0fmwz9pc310cqjk65s0lw0hl-rider-2023.3.2/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_lzma.cpython-38-aarch64-linux-gnu.so
auto-patchelf failed to find all the required dependencies.
```
### Additional context

n/a

### Notify maintainers

@GenericNerdyUsername

### Metadata

built from nixpkgs master (caed20c23ca6fda8e083b1deeb68c77b77f8ca6e)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281432
