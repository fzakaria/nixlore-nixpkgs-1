From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] ci: allow running jobs locally
Date: Mon, 05 May 2025 20:02:25 +0000
Message-ID: <404466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404466
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal is to be able to run `nix-build ci` locally to run (almost) all CI jobs. For contributors, but also for those who work on CI to easily test most of the CI code.

This first step already gets us a good step towards that goal. With the exception of the `nixpks-vet` workflow, which needs more preparation (starting in #405853), the main workflows can now be run with 3 commands:
- `nix-shell --run treefmt` runs `nixfmt`, `keep-sorted` and `editorconfig-checker`. This was introduced in earlier PRs.
- `nix-build ci` runs the `check-shell`, `lib-tests`, `manual-nixos`, `manual-nixpkgs`, `nix-parse` jobs just like in CI, but only for the local system, while CI runs some of them on different systems as well.
- `nix-build ci -A eval.full` runs the eval jobs, as documented in the `ci/eval/README.md` file.

I think it doesn't make sense to run the full eval by default when doing `nix-build ci`, because most people would probably rather let CI do the big eval (?). The same goes for `nix-build ci -A fmt.check`, which runs the formatters - but I think it's more convenient to run the formatters via `treefmt`, which can benefit from caching.

While working on the parse check, I moved the `nix-instantiate` call inside the nix sandbox, thus allowing us to run the minimum nix version without security concerns, as discussed in https://github.com/NixOS/nixpkgs/pull/398122#issuecomment-2800742360. While at it, we also parse with `lix` to make sure the many contributors using that will not suddenly get parse errors eventually (shouldn't happen, but you never know).

## Things done

Ran `nix-build ci --argstr system <system>` for the below platforms.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Test run in a fork's CI.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404466
base-commit: 797c149b3edda00e63ae60499f62fb8979197582
