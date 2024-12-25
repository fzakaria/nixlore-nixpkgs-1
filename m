From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fzf-git-sh: tmux not properly added as dependency
Date: Wed, 25 Dec 2024 23:53:11 +0000
Message-ID: <368223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368223
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
When installing fzf-git-sh, it expects you to have tmux installed. If you don't, you get an error on execution.

## Steps To Reproduce
Run these commands to set up an environment with fzf-git-sh. For this to work, you'll have to not have tmux installed in your system, or the shell environment will reuse it.
```sh
nix shell nixpkgs#fzf-git-sh
bindkey -r '^G' # Only need to run this in case you have zsh-vi-mode, like I do
```
After this, activate `fzf-git-sh` with any of its keyboard shortcuts, such as `^G^B`. You'll see an error message like this as the program starts:
```
/nix/store/1jyfj7687609l2hjvjj3gs1c29ywbdn7-fzf-0.56.2/bin/fzf-tmux: line 22: tmux: command not found
```
## Expected behavior
The error message would not occur.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 24.11 (Vicuna), 24.11.20241223.6c90912`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/4hpdrd3qvj7nks3rrimqm2jdmcga8isc-source`

## Notify maintainers

---
@deejayem
Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368223
