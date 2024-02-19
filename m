From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ripgrep-all now comes with a potentially broken executable
Date: Mon, 19 Feb 2024 05:59:26 +0000
Message-ID: <289902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289902
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As of [v0.10.6](https://github.com/phiresky/ripgrep-all/releases/tag/v0.10.6) (#281462), [`ripgrep-all`](https://github.com/phiresky/ripgrep-all) ships with a binary called `rga-fzf`. However, the Nix package does not include `fzf` in `PATH`, which means that this executable fails if `fzf` is not already in `PATH` for some reason.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure neither `fzf` nor `ripgrep-all` are installed/in `PATH` in any other way
2. `nix shell nixpkgs#ripgrep-all`
3. `rga --version` (works)
4. `rga-fzf --version` (produces `Error: Could not find executable "fzf". Please make sure you have fzf installed.`)
5. `nix shell nixpkgs#fzf`
6. `rga-fzf --version` (the UI will open, indicating that it works)

### Expected behavior
In all honesty, this might be the expected behavior. `rga-fzf` is not the main functionality of `ripgrep-all`, so it might be okay to ship it as is, where running `rga-fzf` will report that `fzf` needs to be installed. However, I was caught off guard by this, and I expected that `rga-fzf` would work.

### Notify maintainers

@zaninime and @Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05.20240213.35ff7e8`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289902
