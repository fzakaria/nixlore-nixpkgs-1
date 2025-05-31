From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] workflows/{check-shell,lib-tests}: use cachix and avoid rebuilds on maintainers-only changes
Date: Sat, 31 May 2025 12:57:49 +0000
Message-ID: <412664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412664
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check-shell workflow needs to rebuild treefmt on 4 systems, whenever it runs, while the lib-tests need to rerun all their tests on every single change to the maintainers file. We can improve both of that by enabling cachix for those workflows and a little bit of restructuring for the lib-tests.

@Mic92 since the `lib/tests/test-with-nix.nix` file seems to be used by NixOS/nix, this technically decreases test coverage *slightly* for Nix: The maintainers and teams files are not build that way anymore. See commit message for details.

## Things done

I can't test the fact that cachix will avoid rebuilds, because my fork can't write to the cache - and I didn't feel like setting up another cache just for that. But that should be fine.

- [x] Tested the lib-tests changes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412664
base-commit: a9e89393355c9f2f6b674c09dbec91bfc9d94977
