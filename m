From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb: fix client/server passthru with overrideAttrs
Date: Tue, 17 Jun 2025 15:19:17 +0000
Message-ID: <417579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417579
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any attribute concatenation onto the result of mkDerivation will break overrideability.

In this case, `(mariadb.overrideAttrs { }).client` will complain, because `client` is not available, anymore.

This commit fixes that. `.server` will be what you expect after the override, while `.client` will just expose the un-overriden client as before. Making the `overrideAttrs` also affect the client in a sensible well is unfortunately not easily done. At all. I think... or maybe @philiptaron you have a better idea?

## Things done

Should cause no rebuilds.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/417579
base-commit: bc2d33a1bbb5847292dc8b9c36a9deb622bff3df
