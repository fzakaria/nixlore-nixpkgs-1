From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: build with RTS -A64M options
Date: Tue, 04 Jun 2024 17:31:43 +0000
Message-ID: <317251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317251
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on #317181 I realized that the `+RTS -A64M -RTS` options in `parallelBuildingFlags` were never passed to GHC, because the arguments are not passed quoted. This means those arguments are actually passed to `Setup.hs`. This can be verified by removing `-rtsopts` from `setupCompileFlags` - after this change the configure command will throw an error, because it doesn't understand the `+RTS ...` argument anymore. Once you pass it properly, the error is gone again and GHC receives the arguments.

Passing the RTS flags to `Setup.hs`  (i.e. cabal) - makes little to zero sense. The same is true for the entire `parallelBuildingFlags` being passed to `setupCompileFlags`: If there was any custom `Setup.hs` script in any package anywhere that benefits from heavy parallelization like this... there would be something wrong with that script! ;)

Those flags were introduced in #86948. The related twitch live stream uses the build of git-annex as a measurement. I get the following numbers when building `git-annex` with `doCheck = false;`:

- current master: 1:40 wall clock / 340s user
- without -A64M: 1:40 wall clock / 340s user
- with this fix: 1:13 wall clock / 280s user

This 27% improvement is essentially the result from that live stream mentioned above. Let's use that, shall we?

## Things done

- Built on platform(s)
  - [x] x86_64-linux: `haskell.lib.overrideCabal haskellPackages.git-annex { doCheck = false; }`
[...]
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/317251
base-commit: 51bd20f7c436b62e9140f77f66771d0e57e9300b
