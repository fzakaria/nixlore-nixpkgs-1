From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alias fern-vim is still in vim-plugins
Date: Wed, 22 May 2024 08:12:42 +0000
Message-ID: <313595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313595
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building the [fern-vim](https://github.com/lambdalisue/vim-fern) vim plugin currently results in an error. 

```shell
❯ nix build github:NixOS/nixpkgs/master#vimPlugins.fern-vim
error:
       … while evaluating a branch condition
         at /nix/store/vh4gqi59i4557jvndfsygkdv47pvrhng-source/pkgs/applications/editors/vim/plugins/aliases.nix:17:5:
           16|   removeDistribute = alias: with lib;
           17|     if isDerivation alias then
             |     ^
           18|       dontDistribute alias

       … while evaluating a branch condition
         at /nix/store/vh4gqi59i4557jvndfsygkdv47pvrhng-source/pkgs/applications/editors/vim/plugins/aliases.nix:10:5:
            9|   removeRecurseForDerivations = alias: with lib;
           10|     if alias.recurseForDerivations or false then
             |     ^
           11|       removeAttrs alias ["recurseForDerivations"]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Alias fern-vim is still in vim-plugins
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#vimPlugins.fern-vim`

### Expected behavior

`fern-vim` builds (or probably better, `vim-fern` builds)

### Additional context

This may possibly be related to the recent renaming `fern-vim -> vim-fern` (https://github.com/lambdalisue/vim-fern/commit/a675dff495a0a0fd15663ebbae585c19825a64c5), which seems to be reflected in https://github.com/NixOS/nixpkgs/blob/543582d5e2c38f1577f59c6e75e9f97d748b1c07/pkgs/applications/editors/vim/plugins/deprecated.json#L12 however, building `nixpkgs#vimPlugins.vim-fern` doesn't yield any result. Possibly similar issue as https://github.com/NixOS/nixpkgs/issues/184552?

**Note**: This was tested on the current master with rev 543582d5e2c38f1577f59c6e75e9f97d748b1c07

### Notify maintainers

Probably @teto due to being an update script issue as well?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240327.2726f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - nixpkgs: `/nix/store/y45vqv6pa8bhgag1dw86rvi6rk55xhxn-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313595
