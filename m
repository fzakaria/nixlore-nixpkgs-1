From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux-which-key: Doesn't work without "xdg-enable" config set
Date: Sat, 25 Jan 2025 01:24:31 +0000
Message-ID: <376560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376560
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hello!

I'm running into an issue where the plugin doesn't work out of the box because on launch it attempts to copy files in the plugin directory, but by default these are in the nix store (which is read-only), causing the launch script to fail.

The plugin creator foresaw this and added [the following instructions](https://github.com/alexwforsythe/tmux-which-key?tab=readme-ov-file#tmux-which-key-xdg-enable) to their repo, which works well (without having to define the custom package now that its part of nixpkgs). 

However, the fact that a user needs to do this isn't immediately obvious and caused me a fair bit of trouble when trying to set it up for the first time.

I propose setting this option by default in the package definition so that future users of the plugin are able to use it without issue.

### Steps to reproduce

1. Add tmux-which-key to the list of plugins in home-manager:
(minimal example)
```nix
    programs.tmux = {
      enable = true;

      plugins = with pkgs.tmuxPlugins; [
        tmux-which-key
      ];
    };
```
2. Launch tmux
3. Attempt to use plugin and see that nothing happens

### Expected behaviour

Plugin works without extra configuration

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```shell
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

### Notify maintainers

@NovaViper 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376560
