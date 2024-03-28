From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: `pipx` package should package shell completions
Date: Thu, 28 Mar 2024 21:27:53 +0000
Message-ID: <299845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299845
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It would be nice if the `pipx` package included shell completions for bash, zsh, fish.

### Steps To Reproduce
Steps to reproduce the behavior:
1. (In fish): `pipx <Tab>`

### Expected behavior
pipx-specific shell completions should show.

### Additional context

One problem specific to `pipx` is that the instructions you get with `pipx completions` do not work unless you know to install the `register-python-argcomplete` binary first (e.g. `nix shell nixpkgs#python311Packages.argcomplete`).

I hope that mimicking https://github.com/NixOS/nixpkgs/blob/3c9cdd296561bc6b9ae49586ca4c293b17d6dda1/pkgs/development/tools/backblaze-b2/default.nix#L80-L83 would work (though I'd also like `fish` completions to be included). I might be able to try that myself at some point, but I'm not very familiar with testing that a patch to `nixpkgs` works.

### Notify maintainers

@natsukium, @mweinelt, @yshym

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 3 paths will be fetched (1.03 MiB download, 8.17 MiB unpacked):
  /nix/store/92slv99qfx8xqf2553aiv9xcb8g2imi6-DarwinTools-1
  /nix/store/yqjmlyiscw9902ksmfdh6p3bf50r6q94-bash-interactive-5.2p26
  /nix/store/1lzkqn0i09c181b6w9343jwlps6pswg1-nix-info
copying path '/nix/store/92slv99qfx8xqf2553aiv9xcb8g2imi6-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/yqjmlyiscw9902ksmfdh6p3bf50r6q94-bash-interactive-5.2p26' from 'https://cache.nixos.org'...
copying path '/nix/store/1lzkqn0i09c181b6w9343jwlps6pswg1-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.4`
 - nixpkgs: `/nix/store/371rdljjbpd9njxnrzns793apg1x1x2k-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299845
