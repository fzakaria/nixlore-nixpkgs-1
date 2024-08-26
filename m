From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eval failure from `vimPlugins.gina-vim`
Date: Mon, 26 Aug 2024 11:17:36 +0000
Message-ID: <337444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337444
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
```
error:
       … while evaluating a branch condition
         at /home/tobim/n/nixpkgs/pkgs/applications/editors/vim/plugins/aliases.nix:17:5:
           16|   removeDistribute = alias:
           17|     if lib.isDerivation alias then
             |     ^
           18|       lib.dontDistribute alias

       … while evaluating a branch condition
         at /home/tobim/n/nixpkgs/pkgs/applications/editors/vim/plugins/aliases.nix:10:5:
            9|   removeRecurseForDerivations = alias:
           10|     if alias.recurseForDerivations or false then
             |     ^
           11|       lib.removeAttrs alias ["recurseForDerivations"]

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Alias gina-vim is still in vim-plugins
```

### Steps To Reproduce

1. `nix-build -A pkgs.vimPlugins.gina-vim`

### Expected behavior
Should not throw.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@GaetanLepage 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240819.dacbc70`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.2`
 - nixpkgs: `/nix/store/dbj6cg93xyjk0px1vrhp6xij8jj5fdz7-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337444
