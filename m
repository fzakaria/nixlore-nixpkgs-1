From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ci: eval/tag action does not find maintainers when the main package file is not modified
Date: Sun, 25 May 2025 06:56:20 +0000
Message-ID: <410720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410720
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem description

On recent Authelia package update PRs, maintainers are not automatically notified by the `eval/tag` GitHub action.

Example PRs where the maintainers where added manually:
- https://github.com/NixOS/nixpkgs/pull/406417
- https://github.com/NixOS/nixpkgs/pull/410714

The problems seems to come from the fact that the only modified file in these PRs is not the main nix file containing the `meta.maintainers` attribute.

## Analysis

When analyzing [the action logs of the last Authelia PR](https://github.com/NixOS/nixpkgs/actions/runs/15234841029/job/42847275623?pr=410714), it indicates the following:
```
> Request reviews
[...]
This PR touches 1 files
File pkgs/servers/authelia/sources.nix is unowned
```

Indeed, a simple Authelia package update PR only updates the `sources.nix` file which contains only the version and hashes.
This `sources.nix` file is then imported by the main file (`default.nix`), which contains the `meta.maintainers` attribute.

## Comments

Looking at the history of Authelia PRs, it does not seems that the maintainers where automatically notified before, so this is not a regression of the GitHub action.

If the GitHub action is expected to only notify changes of files containing the `meta.maintainers` attribute, and the fix would be to modify how the Authelia package files are structured:
- What would be the best way of doing it?
  - Putting the version and hashes into `default.nix` and passing them via arguments to `web.nix`?
- Searching for `sources.nix` files on this repository shows quite a number of packages that split the versions and hashes into a separate file, so this modification would also be wanted for all of these packages.
- Also, the same problem would be present for other types of files, such as `update.sh`, which would not be fixable with this solution

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410720
