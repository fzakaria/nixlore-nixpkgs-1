From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clash-verge-rev: fail to rebuild if set `programs.clash-verge.autoStart = true`
Date: Mon, 19 May 2025 07:32:17 +0000
Message-ID: <408632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408632
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

failure log:

```log
cp: cannot stat '/nix/store/r9xdrjddy7f2ycg566c7c6amkrwzj32n-clash-verge-rev-2.2.3/share/applications/clash-verge.desktop': No such file or directory
```

The reason is that the `clash-verge.desktop` has been changed to `Clash Verge.desktop`

```txt
~
λ ls /nix/store/r9xdrjddy7f2ycg566c7c6amkrwzj32n-clash-verge-rev-2.2.3/share/applications/
 'Clash Verge.desktop'

~
λ ls /nix/store/80pjyak51sj32f24h5yjmh5c4k4abfrc-clash-verge-rev-2.2.3/share/applications/
 clash-verge.desktop
```

while according to [the related modules](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/clash-verge.nix#L38) and [the definition of make-startupitem](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/make-startupitem/default.nix#L33), it will stat and use `clash-verge.desktop` if set `programs.clash-verge.autoStart = true`.

It seems like a nixos module bug, but refer to [desktop-entry-spec](https://specifications.freedesktop.org/desktop-entry-spec/latest/file-naming.html), the desktop-entry-spec shouldn't have space in it. The relevant upstream issue is https://github.com/clash-verge-rev/clash-verge-rev/issues/3401.

The most direct solution is to rename `Clash Verge.desktop` to `clash-verge.desktop` in [the build step](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cl/clash-verge-rev/package.nix#L89), although it's unstable.

```txt
mv $out/share/applications/Clash\ Verge.desktop $out/share/applications/clash-verge.desktop
```

### Steps to reproduce

set the following option in your config:

```nix
{
  programs.clash-verge = {
    enable = true;
    autoStart = true;
  };
}
```

then rebuild

### Expected behaviour

rebuild successfully

### Screenshots

_No response_

### Relevant log output

```console
cp: cannot stat '/nix/store/r9xdrjddy7f2ycg566c7c6amkrwzj32n-clash-verge-rev-2.2.3/share/applications/clash-verge.desktop': No such file or directory
```

### Additional context

_No response_

### System metadata

~
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.11 (Xantusia), 25.11.20250518.292fa7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/wkjmkjrfr9ik1blw8zmv9g5xjl412py8-source`

### Notify maintainers

cc @Guanran928, @bot-wxt1221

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408632
