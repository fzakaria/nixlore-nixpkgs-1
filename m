From: "tarc" <tarc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: conan
Date: Thu, 30 Nov 2023 05:39:08 +0000
Message-ID: <271115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271115
X-GitHub-Login: tarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *conan* on *nix-darwin*

```console
nix build "nixpkgs#conan"
```

### Build log

```console
       > FAILED conans/test/integration/toolchains/meson/test_mesontoolchain.py::test_deactivate_nowrap - Exception:
       > FAILED conans/test/integration/toolchains/meson/test_mesontoolchain.py::test_env_vars_from_build_require - Exception:

[user@system:~]$ nix log /nix/store/yc5pjzfyibnvipxhmphj1wamxf8g8w23-conan-2.0.14.drv
...
E           /nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/sh: line 1: xcrun: command not found
...
E           /nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/sh: line 1: xcrun: command not found
```

### Additional context

It's broken since the version update:

> 14caf2eb45eebce6a8b6289882546bea6beba321
> conan: 2.0.5 -> 2.0.14

### Notify maintainers

@HaoZeke
@agagniere

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix shell nixpkgs#nix-info --command "nix-info" -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixpkgs`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271115
