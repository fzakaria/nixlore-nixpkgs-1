From: "bydmiller" <bydmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix-cmd
Date: Sat, 24 Aug 2024 01:04:09 +0000
Message-ID: <336904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336904
X-GitHub-Login: bydmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nixos-rebuild switch`.

### Build log
```
xdg-desktop-portal-hyprland> [ 55%] Building CXX object CMakeFiles/xdg-desktop-portal-hyprland.dir/src/portals/GlobalShortcuts.cpp.o
nix-cmd> [16/17] Compiling C++ object libnixcmd.so.p/installables.cc.o
nix-cmd> [17/17] Linking target libnixcmd.so
nix-cmd> FAILED: libnixcmd.so 
nix-cmd> g++  -o libnixcmd.so libnixcmd.so.p/built-path.cc.o libnixcmd.so.p/command-installable-value.cc.o libnixcmd.so.p/command.cc.o libnixcmd.so.p/common-eval-args.cc.o libnixcmd.so.p/editor-for.cc.o libnixcmd.so.p/installable-attr-path.cc.o libnixcmd.so.p/installable-derived-path.cc.o libnixcmd.so.p/installable-flake.cc.o libnixcmd.so.p/installable-value.cc.o libnixcmd.so.p/installables.cc.o libnixcmd.so.p/legacy.cc.o libnixcmd.so.p/markdown.cc.o libnixcmd.so.p/misc-store-flags.cc.o libnixcmd.so.p/network-proxy.cc.o libnixcmd.so.p/repl-interacter.cc.o libnixcmd.so.p/repl.cc.o -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,-soname,libnixcmd.so -fuse-ld=gold -Wl,--start-group /nix/store/9krqri5z05j5ncl93jr7m6701j2zaz8k-nix-util-2.25.0pre/lib/libnixutil.so /nix/store/mccadsxm3sgrcx2z0b9c8d5wgnlg7a3z-libarchive-3.7.4-lib/lib/libarchive.so /nix/store/gyzfknwn7glfp3m6ngqgyz380hrlv4z8-nix-store-2.25.0pre/lib/libnixstore.so /nix/store/gkp2j8ay67vi9s9g577m5fpk1dj88jkm-nix-fetchers-2.25.0pre/lib/libnixfetchers.so /nix/store/pnqdc2f5p00jfhirb46sbraf19423dkj-nix-expr-2.25.0pre/lib/libnixexpr.so /nix/store/0wq0r67l1lixwiwb7zyjbpl3yff5nbxw-boehm-gc-8.2.6/lib/libgc.so -lpthread -ldl /nix/store/w106xa5c9q274qr36b8ilvrh8wg3fyb8-nix-flake-2.25.0pre/lib/libnixflake.so /nix/store/87y10zn5m6cm4vp47ayi2cs2zb6d4bag-nix-main-2.25.0pre/lib/libnixmain.so -pthread /nix/store/isqwk2fj3d87ykqkhgr1513jqlrkymr6-lowdown-1.1.0-lib/lib/liblowdown.so -lm /nix/store/qcwlfkj0yggkfvv43y0bv7wyb35w1dh0-editline-1.17.1/lib/libeditline.so -Wl,--end-group
nix-cmd> ../installables.cc:632: error: undefined reference to 'nix::SourceExprCommand::modifyInstallable(nix::ref<nix::Store>, nix::ref<nix::EvalState>, nix::ref<nix::InstallableValue>, std::basic_string_view<char, std::char_traits<char> >, std::basic_string_view<char, std::char_traits<char> >, nix::ExtendedOutputsSpec)'
nix-cmd> ../installables.cc:688: error: undefined reference to 'nix::SourceExprCommand::modifyInstallable(nix::ref<nix::Store>, nix::ref<nix::EvalState>, nix::ref<nix::InstallableValue>, std::basic_string_view<char, std::char_traits<char> >, std::basic_string_view<char, std::char_traits<char> >, nix::ExtendedOutputsSpec)'
nix-cmd> collect2: error: ld returned 1 exit status
nix-cmd> ninja: build stopped: subcommand failed.
error: builder for '/nix/store/8w6vlwdprjhwv2vsniyb4r1jfln9vscx-nix-cmd-2.25.0pre.drv' failed with exit code 1;
       last 30 log lines:
       >     wrap_mode      : nodownload
       >     markdown       : enabled
       >     readline-flavor: editline
       >
       > Found ninja-1.11.1 at /nix/store/al76pgxn6m2i7p5yc9nih5zaajcil7ak-ninja-1.11.1/bin/ninja
       > Running phase: buildPhase
       > build flags: -j4
       > [1/17] Compiling C++ object libnixcmd.so.p/command-installable-value.cc.o
       > [2/17] Compiling C++ object libnixcmd.so.p/built-path.cc.o
       > [3/17] Compiling C++ object libnixcmd.so.p/editor-for.cc.o
       > [4/17] Compiling C++ object libnixcmd.so.p/common-eval-args.cc.o
       > [5/17] Compiling C++ object libnixcmd.so.p/command.cc.o
       > [6/17] Compiling C++ object libnixcmd.so.p/installable-derived-path.cc.o
       > [7/17] Compiling C++ object libnixcmd.so.p/installable-attr-path.cc.o
       > [8/17] Compiling C++ object libnixcmd.so.p/legacy.cc.o
       > [9/17] Compiling C++ object libnixcmd.so.p/installable-value.cc.o
       > [10/17] Compiling C++ object libnixcmd.so.p/installable-flake.cc.o
       > [11/17] Compiling C++ object libnixcmd.so.p/network-proxy.cc.o
       > [12/17] Compiling C++ object libnixcmd.so.p/markdown.cc.o
       > [13/17] Compiling C++ object libnixcmd.so.p/misc-store-flags.cc.o
       > [14/17] Compiling C++ object libnixcmd.so.p/repl-interacter.cc.o
       > [15/17] Compiling C++ object libnixcmd.so.p/repl.cc.o
       > [16/17] Compiling C++ object libnixcmd.so.p/installables.cc.o
       > [17/17] Linking target libnixcmd.so
       > FAILED: libnixcmd.so
       > g++  -o libnixcmd.so libnixcmd.so.p/built-path.cc.o libnixcmd.so.p/command-installable-value.cc.o libnixcmd.so.p/command.cc.o libnixcmd.so.p/common-eval-args.cc.o libnixcmd.so.p/editor-for.cc.o libnixcmd.so.p/installable-attr-path.cc.o libnixcmd.so.p/installable-derived-path.cc.o libnixcmd.so.p/installable-flake.cc.o libnixcmd.so.p/installable-value.cc.o libnixcmd.so.p/installables.cc.o libnixcmd.so.p/legacy.cc.o libnixcmd.so.p/markdown.cc.o libnixcmd.so.p/misc-store-flags.cc.o libnixcmd.so.p/network-proxy.cc.o libnixcmd.so.p/repl-interacter.cc.o libnixcmd.so.p/repl.cc.o -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,-soname,libnixcmd.so -fuse-ld=gold -Wl,--start-group /nix/store/9krqri5z05j5ncl93jr7m6701j2zaz8k-nix-util-2.25.0pre/lib/libnixutil.so /nix/store/mccadsxm3sgrcx2z0b9c8d5wgnlg7a3z-libarchive-3.7.4-lib/lib/libarchive.so /nix/store/gyzfknwn7glfp3m6ngqgyz380hrlv4z8-nix-store-2.25.0pre/lib/libnixstore.so /nix/store/gkp2j8ay67vi9s9g577m5fpk1dj88jkm-nix-fetchers-2.25.0pre/lib/libnixfetchers.so /nix/store/pnqdc2f5p00jfhirb46sbraf19423dkj-nix-expr-2.25.0pre/lib/libnixexpr.so /nix/store/0wq0r67l1lixwiwb7zyjbpl3yff5nbxw-boehm-gc-8.2.6/lib/libgc.so -lpthread -ldl /nix/store/w106xa5c9q274qr36b8ilvrh8wg3fyb8-nix-flake-2.25.0pre/lib/libnixflake.so /nix/store/87y10zn5m6cm4vp47ayi2cs2zb6d4bag-nix-main-2.25.0pre/lib/libnixmain.so -pthread /nix/store/isqwk2fj3d87ykqkhgr1513jqlrkymr6-lowdown-1.1.0-lib/lib/liblowdown.so -lm /nix/store/qcwlfkj0yggkfvv43y0bv7wyb35w1dh0-editline-1.17.1/lib/libeditline.so -Wl,--end-group
       > ../installables.cc:632: error: undefined reference to 'nix::SourceExprCommand::modifyInstallable(nix::ref<nix::Store>, nix::ref<nix::EvalState>, nix::ref<nix::InstallableValue>, std::basic_string_view<char, std::char_traits<char> >, std::basic_string_view<char, std::char_traits<char> >, nix::ExtendedOutputsSpec)'
       > ../installables.cc:688: error: undefined reference to 'nix::SourceExprCommand::modifyInstallable(nix::ref<nix::Store>, nix::ref<nix::EvalState>, nix::ref<nix::InstallableValue>, std::basic_string_view<char, std::char_traits<char> >, std::basic_string_view<char, std::char_traits<char> >, nix::ExtendedOutputsSpec)'
       > collect2: error: ld returned 1 exit status
       > ninja: build stopped: subcommand failed.
```
### Additional context

The build fails during the linking stage due to undefined references to nix::SourceExprCommand::modifyInstallable. This issue may be related to missing or incorrectly linked libraries, or a mismatch between header and implementation files.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240811.a58bc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.24.0pre20240723_fbe214b`
 - nixpkgs: `/nix/store/h60m1fwahjd2mv6gsg77ji3vb4gpj4dk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336904
