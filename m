From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZSH compinit takes forever when `unsetopt CASE_GLOB` is used
Date: Thu, 25 Jan 2024 21:21:24 +0000
Message-ID: <283862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283862
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
So i did not have that issue before upgrading to nixos 23.11
but since then my zsh shell took forever to run.

i realized thanks to zprof that it was compinit and compaudit that took that long, disabling my completion plugin fixed the issue so i digged into it to find what line caused the issue, i was able to isolate that it is `unsetopt CASE_GLOB`.

i know it isn't because of my zshrc because i ran zsh without any config too to test it
### Steps To Reproduce
```bash
zsh -d -f -i # (to have no rc / a clean shell)
autoload -Uz compinit # to be able to use compinit
unsetopt CASE_GLOB # if this line is not used, it does not take forever
compinit # takes forever if  the above line is used
```

### Expected behavior
it should be near instant, that's how it works on my other non nixos computer and on my nixos computer before upgrading to 23.11
i also tried on the nixos-unstable channel.

the issue also happens with compaudit.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.13, NixOS, 24.05 (Uakari), 24.05pre574351.612f97239e2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(alkeryn): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283862
