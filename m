From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: Improve workflow for adding Vim plugins
Date: Thu, 07 Mar 2024 11:17:33 +0000
Message-ID: <294029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294029
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When adding a Vim plugin, the steps described in the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs-adding-new-plugins-to-nixpkgs) are incomplete.
As well as running `./update.py`, you need to go and edit `generated.nix`.
Not only is this missing from the docs, but goes against the "do not edit" notice at the top of the file.
You can see my confusion in [this PR](https://github.com/NixOS/nixpkgs/pull/294008).

## Suggested fix

If `VimEditor` (defined in `pkgs/applications/editors/vim/plugins/update.py`) overrides `Editor.add` (defined in `maintainers/scripts/pluginupdate.py`) and adds on a bit to append the necessary code to `generated.nix` before committing, then that will improve adding basic plugins.
This seems to me to be the most user friendly change, and the docs can stay as they are.

I'm not sure how to handle plugins which need an entry in `overrides.nix`. Perhaps that just needs to be done manually.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294029
