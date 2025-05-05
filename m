From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: add preFetch hook
Date: Mon, 05 May 2025 20:52:30 +0000
Message-ID: <404488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404488
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows running code to change the environment before the nix-prefetch-git script is run.  In particular, it allows setting things like NIX_PREFETCH_GIT_CHECKOUT_HOOK, which allows additional code to be run before deleting the .git directory.

This also means there's potentially value in performing a deep clone then removing the .git directory, so remove the assertion that prevents doing so.

My specific use case is building Git from source: when using the source in Git's own Git repository, it doesn't contain some of the files that are included in the distribution packages that Nixpkgs' `git` package builds from, and which need the `.git` directory to exist to build. Setting `leaveDotGit` and doing things in `postFetch` works, but means the build does a bunch of additional work to make the `.git` directory more deterministic. Setting `NIX_PREFETCH_GIT_CHECKOUT_HOOK` to do this step means the `.git` gets removed as normal, but not until the quick steps that need the `.git` directory have completed.

## Things done

- [x] Run tests.fetchgit on x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Updated fetcher documentation.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404488
base-commit: e8f532dea2f4470f8e78da764bb6d2fae07ec4ce
