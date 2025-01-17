From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Fri, 17 Jan 2025 19:32:34 +0000
Message-ID: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The bash integration in foot produces undesirable characters in gnome-terminal (and possibly other terminals), for example:

```
[username@hostname]$ echo hello
e]133;Chello

```

When the integration is disabled the undesirable characters no longer appear.

### Steps to reproduce

Enable foot, its bash integration, and gnome-terminal in configuration.nix: 
```
  programs = {
    foot.enable = true; 
    foot.enableBashIntegration = true;  # ie: the default
    gnome-terminal.enable = true;
  };
```

Start a gnome-terminal:
```
[username@machine]$ echo hello
e]133;Chello

```

Disable foot's bash integration:
```
  programs = {
    foot.enable = true;
    foot.enableBashIntegration = false;
    gnome-terminal.enable = true;
  };
```

Start a gnome-terminal:
```
[username@machine]$ echo hello
hello

```

### Expected behaviour

I would expect the bash integration for foot to not affect other terminals.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.20250106.3f0a8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source`

### Notify maintainers

@sternenseemann
@wahjava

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374613
