From: "thytom" <thytom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alacritty: darwin "can't find terminal definition"
Date: Wed, 28 May 2025 20:08:23 +0000
Message-ID: <411867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411867
X-GitHub-Login: thytom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`alacritty` launches using `zsh` shell with the following error:

```
/nix/store/hdfblacqqr9zz05cr4d5dsq5pzv3habi-set-environment:9: can't find terminal definition for alacritty
/nix/store/hdfblacqqr9zz05cr4d5dsq5pzv3habi-set-environment:22: can't find terminal definition for alacritty
```

Text input is completely broken, the terminal is effectively unusable.

This was following an upgrade from `nixpkgs` commit f3a2a06 to unstable today, e0042ded.

I ran `find` on /run/current-system and found that the terminfo files do exist, however `etc/terminfo` is no longer populated and instead it all resides in `sw/share/terminfo`.

`kitty` appears to have the same terminfo setup and works without issue. Possibly a problem with `set-enrivonment`?

### Steps to reproduce

1. Install `alacritty`
2. Launch `alacritty`
3. Error occurs on launch

### Expected behaviour

Alacritty launches without a problem.

### Screenshots

![Image](https://github.com/user-attachments/assets/b84bc70c-387d-4ea2-875f-fa978094239d)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/8xkqqmadiclj5fm60zhssww72xn9j50b-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Br1ght0ne 
@r-vdp 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411867
