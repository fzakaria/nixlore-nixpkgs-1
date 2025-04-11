From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkosi: can't call ukify with python because it is wrapped
Date: Fri, 11 Apr 2025 15:33:10 +0000
Message-ID: <397962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397962
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Thanks for the work on the recent update to mkosi v25.3!

I am getting this error when trying to build a USI (UKI) now:

```
‣  Compressing /home/tom/.cache/mkosi/mkosi-workspace-koise66p/initrd with zstd
  File "/nix/store/rysqgpksphzh87vk6q1knd3qhj1hjxaf-systemd-257.3/bin/ukify", line 1
    ELF
SyntaxError: source code cannot contain null bytes
‣ "/nix/store/15w8cbrmj7pzx61cnjkzcjw1yppksx83-python3-3.12.9-env/bin/python3.12 /nix/store/rysqgpksphzh87vk6q1knd3qhj1hjxaf-systemd-257.3/bin/ukify --version" returned non-zero exit code 1.
```


### Steps to reproduce

The problem is that ukify is written in python but in nixpkgs the python script
is wrapped:

```console
❯ file $(nix build --no-link --print-out-paths nixpkgs#systemdUkify.out)/bin/{ukify,.ukify-wrapped}
/nix/store/x87l5c2xqq300g47r9cql8jiag0yn116-systemd-257.3/bin/ukify:          ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/ld-linux-x86-64.so.2, BuildID[sha1]=bda7b89002da6c53e5a42352a9d0e3c2414dcc21, for GNU/Linux 3.10.0, not stripped
/nix/store/x87l5c2xqq300g47r9cql8jiag0yn116-systemd-257.3/bin/.ukify-wrapped: a /nix/store/15w8cbrmj7pzx61cnjkzcjw1yppksx83-python3-3.12.9-env/bin/python3 script text executable
```

Not sure if it is possible to simply drop the patch for replacing calls to ukify
or if instead the patch should point to the wrapped executable name?

### Expected behaviour

mkosi builds successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250411.6f061f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tom/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tom/.nix-profile/etc/xdg/nix/nix.conf:/home/tom/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/tom/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tom/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/433ipd9axfqx86mm6s9wn6ix4gpd91si-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/b9b8mvcrbq5dy1xb4n5y59hc8axj0yzf-lix-2.91.1/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`


### Notify maintainers

@malt3 
@msanft 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397962
