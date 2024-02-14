From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: darwin.Libsystem
Date: Wed, 14 Feb 2024 08:42:07 +0000
Message-ID: <288746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288746
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I don't know how to reproduce. I just know it doesn't build on my system — MacBook Pro M1 running macOS Ventura 13.6.3 (22G436) — and it happens when running the command `nix-shell -p nix-info --run "nix-info -m"`.

### Build log

Relevant bit:

```console
building '/nix/store/716ip9bqnx9zh9alzrk3sw8bx8fjfyv7-source.drv'...

trying https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 12.5M    0 12.5M    0     0  5727k      0 --:--:--  0:00:02 --:--:-- 7470k
unpacking source archive /private/tmp/nix-build-source.drv-0/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
tar (child): /private/tmp/nix-build-source.drv-0/file: Cannot open: No such file or directory
tar (child): Error is not recoverable: exiting now
tar: Child returned status 2
tar: Error is not recoverable: exiting now
error: builder for '/nix/store/716ip9bqnx9zh9alzrk3sw8bx8fjfyv7-source.drv' failed with exit code 2;
       last 11 log lines:
       >
       > trying https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > 100 12.5M    0 12.5M    0     0  5727k      0 --:--:--  0:00:02 --:--:-- 7470k
       > unpacking source archive /private/tmp/nix-build-source.drv-0/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
       > tar (child): /private/tmp/nix-build-source.drv-0/file: Cannot open: No such file or directory
       > tar (child): Error is not recoverable: exiting now
       > tar: Child returned status 2
       > tar: Error is not recoverable: exiting now
       For full logs, run 'nix-store -l /nix/store/716ip9bqnx9zh9alzrk3sw8bx8fjfyv7-source.drv'.
error: 1 dependencies of derivation '/nix/store/f4c00h6hkwr92dqhrpnhgy7rkmwp0xmp-Libsystem-1238.60.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fd8ra443yhfqhxvxb5623yjspn8z0cl9-Libsystem-1238.60.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l0ggnv0nf3hn8mkylwrd86pvzvsx6m19-bootstrap-stage3-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a8cx5gwkfyqyykpx3sliq030ql3mkif0-bootstrap-stage4-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7k0i03ywki2k27yzlzi0x72fs22zyqf5-cctools-binutils-darwin-wrapper-16.0.6-973.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y2fmfhqss05g1bzz7k5nm05y03fn5zaz-cctools-binutils-darwin-wrapper-16.0.6-973.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jxk6b8pa0jskn6gwmqbqmlgajz6hky63-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qpp5lbsk9c7367x57alra953xgb0v8kq-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xmdq963r6mw6zid00yg21vzn244karrw-clang-wrapper-16.0.6.drv' failed to build
building '/nix/store/0qw7dvrhqdncj27rgwfzjwbh1yyvq8kb-pbzx-1.0.2.drv'...
error: 1 dependencies of derivation '/nix/store/wm584mi240gm9lnn0m9cbdym4q3icilv-perl-5.38.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ynav3s2g51i8wsfndjg1jj2lidks2xqz-perl-5.38.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lzrj01vbg3fnmlrd24valh7fg7ikpk7a-stdenv-darwin.drv' failed to build
error: build of '/nix/store/lzrj01vbg3fnmlrd24valh7fg7ikpk7a-stdenv-darwin.drv', '/nix/store/wpnamibfcld4xj6gm2n2q5kc1jk2s02m-bash-interactive-5.2p26.drv', '/nix/store/xxpbmm0g38mdjxsshlx0grcp1vk6bcir-bash-5.2p26.drv', '/nix/store/yy31ldkg2f399lzy4y5my4mnsk2vwxrc-nix-info.drv' failed
```

Full log: https://gist.githubusercontent.com/runeksvendsen/c8563e7c3d1ea3c7b865a3945b0eb113/raw/fb1bab301938be64e8d11c55ddc5d2dba9c3608e/Libsystem-1238.60.2.log

### Additional context

I'm on a MacBook Pro M1 running macOS Ventura 13.6.3 (22G436). I have just installed Nix in an x86 emulated terminal, and when running `nix-shell -p nix-info --run "nix-info -m"` to verify the installation works, it ends up failing because a dependency of `darwin.Libsystem` can't be built.

### Notify maintainers

@copumpkin @gridaphobe 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

**This command is precisely what fails, due to `Libsystem-1238.60.2` failing to build, so I can't paste the output of it**. See build failure logs above.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288746
