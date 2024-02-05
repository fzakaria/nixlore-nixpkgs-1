From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move `nixpkgs-check-by-name` to a separate repository
Date: Mon, 05 Feb 2024 20:11:38 +0000
Message-ID: <286559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286559
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-check-by-name` is the tool used for the `pkgs/by-name` CI check. Its source code is defined in Nixpkgs itself under [`pkgs/test/nixpkgs-check-by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test/nixpkgs-check-by-name).

While it's somewhat convenient for it to be in the same repository it checks, experience has shown that it's really a separate project, especially after https://github.com/NixOS/nixpkgs/pull/281374, which started pinning the tooling.

It would be best if this codebase was moved to a separate repository, with benefits such as:
- A separate issue/PR tracker, making it easy to track issues and watch for updates. Currently I'm using [a milestone](https://github.com/NixOS/nixpkgs/milestone/25) to do that instead.
- Improves clarity on the update process, because currently there's always two Nixpkgs PRs needed to apply a change (the first to change the codebase, the second to update the pinned CI tooling)
- A separate Hydra jobset can significantly shorten turnaround time, since there's no need to wait for the NixOS channel to update anymore (that's what is currently used to avoid having to build the tooling for every CI run triggered in GitHub Actions).
- Versioning the tool properly improves signalling regarding the significance of updates.

With more details:
- Move `pkgs/test/nixpkgs-check-by-name` (except `./scripts`) to something under https://github.com/NixOS
  - This codebase is showing promise to also be useful for non-`pkgs/by-name` checks, so a name not specific to that might be best
  - @philiptaron suggested `nixpkgs-vet`, since it "vets" the Nixpkgs Architecture :)
- Create a separate Hydra project for the codebase and set up the Nixpkgs-side pinning to use it
  - It's not necessary to expose the tooling's Nix derivation in Nixpkgs, because pinning for CI is best based directly on the store path, because it makes CI very fast because it doesn't need to download any Nixpkgs
- Make at least me the owner of the repository

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286559
