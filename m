From: "urioTV" <urioTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nushell: users.users.username.shell = pkgs.nushell makes .gtkrc-2.0 symlink a file
Date: Mon, 27 Jan 2025 13:35:32 +0000
Message-ID: <377311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377311
X-GitHub-Login: urioTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

First of all I created another issue on Home-Manager repo because I'm not sure where the problem actually is: [https://github.com/nix-community/home-manager/issues/6362](url)

I absolutely do not understand why and how this issue happens but after debugging I'm pretty sure that's it.

When I change users.users.username.shell from zsh to nushell .gtkrc-2.0 symlink becomes a file and makes a conflict because home-manager needs to overwrite it. When I delete file manually and I let home-manager do its job it makes .gtkrc-2.0 a file not a symlink.

When I return to zsh everything is back to normal(it needs reboot).

If someone can try to reproduce the issue I would be grateful because It's really weird. This option shouldn't affect .gtkrc-2.0 file in any way.



Okay after some testing I noticed that something creates a .gtkrc-2.0 file in ~/ even when I change the default location of .gtkrc-2.0. What is odd is the fact that this file is always generated as a copy of original. It contains nix store path etc. However it's a file not a symlink. When I rollback to zsh everything goes back to normal. File does not generate.

I think that maybe home-manager have problems when nushell is a default shell for a user but I cannot be sure because this is the only file that makes problems.

### Steps to reproduce

Set users.users.username.shell to pkgs.nushell

Reboot

Symlink .gtkrc-2.0 gets overwritten with it's exact copy but it's a file not a symlink.

### Expected behaviour

.gtkrc-2.0 should be left alone

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`


### Notify maintainers

@Br1ght0ne 
@JoaquinTrinanes 
@JohnTitor 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377311
