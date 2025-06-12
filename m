From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: update nixos-render-docs CI failing
Date: Thu, 12 Jun 2025 11:49:24 +0000
Message-ID: <416119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416119
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am currently working on nixos-render-docs (**nrd**). Working on this draft PR: https://github.com/NixOS/nixpkgs/pull/409083 (example of a failing [check](https://github.com/NixOS/nixpkgs/actions/runs/15606911481)).

It appears that the CI refactoring concerning the doc make it difficult to update nrd since this package is taken from a pinned `nixpkgs`.

In other words, any change `nrd` is not considered unless the changes are in the pinned `nixpkgs` (I am referring to this file `ci/pinned-nixpkgs.json`).

Additionally, I tried to override the `nixpkgs` argument locally to try to build the doc with the `nixpkgs` containing the update (`nix-build ci -A manual-nixpkgs -A manual-nixpkgs-tests --arg nixpkgs \".\"`).
But it is not picked up since `doc/default.nix` re-import the ci default (`pkgs ? (import ../ci { }).pkgs`) thus losing the command line argument.

Is it a bug or did I miss something?

Thanks!

Related to: https://github.com/NixOS/nixpkgs/pull/412102

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416119
