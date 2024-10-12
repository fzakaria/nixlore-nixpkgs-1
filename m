From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux: versions later than 3.4 break default shell behaviour on darwin
Date: Sat, 12 Oct 2024 15:06:34 +0000
Message-ID: <348103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348103
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The following commit 80931ba844da56228943f61b655a061f7f8a06a3 pushing tmux to 3.5 appears to cause the users shell to not be respected inside of a tmux session on nix-darwin, always falling back to `/bin/sh` no matter if the `default-shell` option is set correctly or not.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use tmux 3.5 or later (commit 80931ba844da56228943f61b655a061f7f8a06a3 or newer) on a nix-darwin system
2. Observe that you are always defaulted to `/bin/sh`, despite having another shell defined as default (both natively via `chsh` or by forcing `default-shell` in tmux)

### Expected behavior
tmux respects and uses the correct user shell as it did in 3.4 and below.

### Additional context
For now I need to revert to tmux 3.4, and I'm using the following overlay:
https://github.com/x123/dotfiles/commit/1808a2e5d3fb960d66317d2232a150f23e3b5db3#diff-4c16758b5c5c0626884ec3692e2130e50cc772d436e95e2e0257fbee75b9cfe9R6

### Notify maintainers

@matthiasbeyer 

### Metadata
```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/fpivx4sjcp2vk4rp9nhliln5cwcp3kc6-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348103
