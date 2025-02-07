From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xdg: `xdg.autostart.enable = false` has no effect
Date: Fri, 07 Feb 2025 18:29:57 +0000
Message-ID: <380166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380166
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I don't want xdg autostarts because I don't want random packages I have in systemPackages to start some service automagically.

So I tried to set:

https://github.com/Atemu/nixos-config/blob/753f6ae28b7554c978b3da3ae6b364445802d799/common.nix#L173-L174

But in actuality it's entirely ineffective because `/etc/xdg` is linked unconditionally:

https://github.com/NixOS/nixpkgs/blob/44cca36061da6c637df578f58416d5d61d9b722b/nixos/modules/config/system-path.nix#L158

### Steps to reproduce

1. Have a package that has an autostart file in systemPackages
2. `xdg.autostart.enable = false`
3. See autostart unit created

### Expected behaviour

It should not link `/etc/xdg/autostart`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

799ba5bffed04ced7067a91798353d360788b30d

### Notify maintainers

@NixOS/freedesktop 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380166
