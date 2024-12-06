From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update instructions for individual vimPlugins are broken
Date: Fri, 06 Dec 2024 09:21:08 +0000
Message-ID: <362349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362349
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I was trying to update a single plugin (`lazy.nvim`) in nixpkgs and followed [these instructions](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#updating-plugins-in-nixpkgs-updating-plugins-in-nixpkgs)

To update individual plugins it tells me to run:
```sh
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "nvim-treesitter" "LazyVim"'
```
This command does not work, it errors with:
```
❯ nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "nvim-treesitter" "LazyVim"'
usage: vim-plugins-updater [-h] [--nixpkgs NIXPKGS] [--input-names INPUT_FILE] [--out OUTFILE] [--proc PROC]
                           [--github-token GITHUB_TOKEN] [--no-commit] [--debug {DEBUG,INFO,WARNING,ERROR}]
                           {add,update} ...
vim-plugins-updater: error: unrecognized arguments: nvim-treesitter LazyVim
```
The arguments of the script might have diverged form it's documentation or the documented command might be incomplete. Is there still an option to update individual plugins? If so let me know and I'll send a PR to update or clarify the documentation.

## Steps To Reproduce

Steps to reproduce the behavior:

1. run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "nvim-treesitter" "LazyVim"'`
2. see error

## Expected behavior

plugin is updated

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@PerchunPak I think you implemented the functionality

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362349
