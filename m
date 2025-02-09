From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Sun, 09 Feb 2025 18:17:25 +0000
Message-ID: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This rewrites the Vim plugins updater to use [nixpkgs-updaters-library](https://nupd.perchun.it/)

Command to run: `nix-build -A vimPluginsUpdater && ./result/bin/vim-plugins-updater --help`
[The script without diff](https://github.com/PerchunPak/nixpkgs/blob/vim-updater-nupd/pkgs/applications/editors/vim/plugins/utils/update.py)

## Old implementation problems

The [`nixpkgs-plugin-update`](https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py) is used for sharing some updater logic between the Vim plugins updater, Luarocks updater, and Kakoune plugins updater. It was designed as a simple 100-line script: load a CSV table, fetch the last commit and its hash, and write it to `generated.nix`. But as time passed, the number of Vim plugins in nixpkgs grew into the thousands. As a result, the script is extremely slow, and the spaghetti mess makes adding any new features practically impossible.

Thus, someone improved it, added parallelization, and some other features, probably. As a result, we now have Frankenstein. To avoid the same thing, the library is designed with extensibility in mind and learns from mistakes made in `nixpkgs-plugin-update`.

Here is a list of some major issues with `nixpkgs-plugin-update`. It is impossible to fix them without a complete rewrite.

- Inflexible structure: there is a single class that has a few methods, but the main work is done in [one method](https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L732).
- Completely independent `Plugin` and `PluginDesc`: the second class contains info that we got from the input file, the first contains already fetched information. You [cannot get `PluginDesc` from `Plugin` and vice versa](https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L1132) without making network calls or assuming some values are the same (they may be different because of redirects).
- Network calls are repeated for every plugin, currently it uses **5** different ways to fetch information: [`nix-prefetch-git`](https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L187), [`git ls-remote --tags`](https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L139), [straight up fetch for .gitmodules](https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L230), [undocumented XML GitHub API](https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L240), [GraphQL GitHub API](https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L265). Yes, **undocumented and probably deprecated** XML API.

## Feature comparison

We get:
- Much faster execution time - without cache, it takes only 3 minutes (compared to the old script that executed in ~1h or more). With a warm cache, it is 15 seconds.
- Much much much better UX and DX (just run the `--help` command and see what I am talking about)
- Support for metadata. Now there is also a description, link to homepage, license, and properly formatted version (`{tag}-unstable-{date}`)
- Infinite room for easier implementation of new features - the old script is impossible to modify without breaking something and losing all hair.
- (in the next PR) fetching latest git tags instead of commit! This was almost impossible to implement before, but it is now already implemented in https://github.com/PerchunPak/nixpkgs-updaters-library/pull/2 (thanks @khaneliman!). I just need to put a few function calls to enable it for Vim plugins, but I would prefer to do this in a separate PR.
- In the future, we may automatically get new features and bugfixes that I could implement in nupd. For example, https://github.com/PerchunPak/nixpkgs-updaters-library/pull/2 or [referencing plugin by its id in the update command](https://github.com/NixOS/nixpkgs/pull/481733), which requires zero changes to the script.

We lose:
- Automatic run of nvim-treesitter grammars updater when nvim-treesitter itself updates. I don't really see this feature as that important, if we can do `vim-plugins-updater update && nvim-treesitter-updater update`. Alternatively, we can just introduce `writeShellScript` with the alias.
- ~~Referencing the plugin by its name. It was possible because nixpkgs-plugin-update's function for parsing the CLI argument had access to the output file. Right now, I do not want to give the current function that access and want to keep it very simple.~~ Added this in https://github.com/NixOS/nixpkgs/pull/481733
- Support for non-GitHub plugins in the updater script. There are only 26 non-GitHub Vim plugins in nixpkgs, and adding support for every possible Git hosting platform is too big a maintenance burden. Remember that this rewrite also fetches all metadata for the plugin. It is much easier and better to package those plugins in `non-generated` and update them using `nix-update`. It's either we lose metadata info for non-GitHub plugins or just package them manually
- Auto-commit. Personally, I hate that feature. But I can add a print at the end with `git commit` commands (committing it from nix devshell sets author to an empty string, so I don't really see the reason to execute it automatically). But what to print when the user updates multiple plugins?
- An infinite number of sketchy bugs that are hidden everywhere (yes, I do hate nixpkgs-plugin-update).

## Design decisions

- Everything is async: most of the time is spent on doing network requests, this is where asynchronous code thrives.
- Strict typing allows the best DX. Although it is totally optional for users of nupd

The updater script has to implement only a few classes; the rest is handled by the library.

- `VimEntryInfo`: information about a plugin that is read directly from CSV (includes GitHub URL, branch, and alias)
- `VimEntry`: already prefetched information (`info` attribute links back to `EntryInfo` instance of this plugin, hash, commit, etc)
- `VimMiniEntry`: minified information that is stored in the result file. If we don't minify anything, the output file is multiple times larger
- `VimImpl`: implements some general methods like `get_all_entries`

Dividing plugin information to `EntryInfo` and `Entry` was inspired by nixpkgs-plugin-update's `PluginDesc` and `Plugin`, the rest just logically followed. The classes are named `Entry*` instead of `Plugin*` because the library tries to be agnostic to what the user fetches. Entry can be a git repo or even a GNOME plugin.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380691
base-commit: d273b5ed5609de101da41d8e7f9fc46e579d66a7
