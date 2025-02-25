From: "z0w13" <z0w13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxPlugins.catppuccin: resulting derivation is older version than version specified in nixpkgs-unstable
Date: Tue, 25 Feb 2025 23:17:06 +0000
Message-ID: <385119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385119
X-GitHub-Login: z0w13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When installing `tmuxPlugins.catppuccin` from `nixpkgs-unstable` the resulting derivation does not match the [v2.1.2 tag of catppuccin/tmux](https://github.com/catppuccin/tmux/releases/tag/v2.1.2) despite it specifying that version in fetchFromGithub

The hash does seem to mismatch what `nix-prefetch-github` returns for that same tag:
 `sha256-EHinWa6Zbpumu+ciwcMo6JIIvYFfWWEKH1lwfyZUNTo=` in nixpkgs vs
 `sha256-vBYBvZrMGLpMU059a+Z4SEekWdQD0GrDqBQyqfkEHPg=` from `nix-prefetch-github --rev v2.1.2 catppuccin tmux`

### Steps to reproduce

Minimal flake can be found @ https://github.com/z0w13/nixpkgs-tmux-catppuccin-repro with nixpkgs-unstable locked to a version displaying the issue.

```bash
git clone https://github.com/z0w13/nixpkgs-tmux-catppuccin-repro.git
cd nixpkgs-tmux-catppuccin-repro
nix build .#catppuccin
# check result/ and see that content does not match with the tag in the repo
```

### Expected behaviour

It installs the correct v2.1.2 version instead of whatever version we end up with


### Additional context

Additionally, master seems to have already moved to a newer version so I assume the issue is resolved there, but I'm still, wondering how this happened in the first place?

Running the repro on my system with `nix build --option substitute false .#catppuccin` dus give me a hash mismatch so I assume one of my substituters is caching it incorrectly somehow?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.20250208.a45fa36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/wlicjyms3s5pnzi3hmsaysn000rmc6ls-source`

### Notify maintainers

@jnsgruk 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385119
