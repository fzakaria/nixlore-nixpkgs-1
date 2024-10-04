From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: acl2
Date: Fri, 04 Oct 2024 10:02:18 +0000
Message-ID: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
$ nix run nixpkgs#acl2
```
I have a suggestion regarding the build options for ACL2.
Currently, the build option for ACL2 is set to `all`, which tries to build all the recipes for ACL2.
This leads to the following issues:

- The build fails on both NixOS and nix on Ubuntu.
- The cause is that it tries to build Quicklisp.
- In the first place, `all` is an alias for `regression-everything`, and is a non-standard option as described below:
  > A very full build, including very slow books. Most users will not want to use this target. It is useful for, e.g., regression testing before releases. Note that EXCLUDED_PREFIXES may not work with the `regression-everything` target.

- Therefore, I suggest building with the `basic` target, which is the standard build option.
  > The default. This is a lightweight selection of books for reasoning about arithmetic, lists, sets, strings, I/O, etc., and other miscellaneous tools and macros. Many users may find "basic" to be a convenient starting place.

### Build log

https://gist.github.com/tani/1895f5fbe5e490ba27c0b14649a247e7

### Additional context

I would like to ask you the followings:

- Could you still install acl2 with your nix?
- Should I separate the package, something like `acl2-basic`?

### Notify maintainers

@kini @raskin

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20240926.1925c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos-24.05, nixos-wsl"`
 - nixpkgs: `/nix/store/fpivx4sjcp2vk4rp9nhliln5cwcp3kc6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346392
