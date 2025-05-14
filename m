From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zathura: Doesn't open pdf files.
Date: Wed, 14 May 2025 10:10:55 +0000
Message-ID: <406988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406988
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

My issue is almost identical to https://github.com/NixOS/nixpkgs/issues/210119, so I'm adapting the text from that:

The [zathura package definition](https://github.com/NixOS/nixpkgs/blob/e0e5e94c1f96f72568b0514ea64a027ff4458cc8/pkgs/applications/misc/zathura/default.nix#L6), per my understanding, shows that pdf-supporting plugins are installed by default.



### Steps to reproduce

install zathura from nixos unstable
run zathura ./file.pdf




### Expected behaviour

zathura opens the document without complaining and works out of the box.

### Screenshots





### Relevant log output

```console
[user@system:~]$ zathura file.pdf
warning: Found no plugins. Please install at least one plugin.
warning: Unknown option: smooth-scroll
info: Opening plain database via sqlite backend.
warning: sqlite database already exists. Set your database backend to sqlite. See zathurarc(5) for details.
error: Could not determine file type.
```

### Additional context

I installed zathura in my NixOS config.
The zathura I get with ``nix run github:nixos/nixpkgs/nixos-unstable#zathura`` *does* open pdf files, even though I'm on nixos unstable already, so it should be the same pkg.

### System metadata

```
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05pre797896.d89fc19e405c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/r0b5iy5x3s7vwj3fsf0v1snm19qi65m6-nixos/nixos`
```

### Notify maintainers

cc @sergei-mironov @globin @TethysSvensson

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406988
