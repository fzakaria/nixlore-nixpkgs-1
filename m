From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Sat, 17 May 2025 12:25:27 +0000
Message-ID: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, `pg_config` would report the paths of the underlying `postgresql` derivation and not the paths of the `buildEnv` that `postgresql.withPackages` creates.

That's a problem when users of `pg_config` use it to find PostgreSQL's `sharedir`, in which they'd like to find the extensions added via `withPackages`. Those are only linked into the created `buildEnv`, but not available in the `postgresql` derivation.

By providing our own `nix-support/pg_config.env` file, we can swap out those paths. We also do the same for the -man output, because this output is linked into `buildEnv` as well. Other paths, which are not available in the `buildEnv` environment, will still link to the original `postgresql` derivation. Win-win!

This came up in #404027, where it's currently required to pass the following `cmakeFlags`:
```nix
    "-DPG_CONFIG=${pgWithExtensions.pg_config}/bin/pg_config"
    "-DPostgreSQL_EXTENSION_DIR=${lib.getDev pgWithExtensions}/share/postgresql/extension/"
    "-DPostgreSQL_PACKAGE_LIBRARY_DIR=${lib.getDev pgWithExtensions}/lib/"
```

Even though `pg_config` is made available, the two paths still need to be specified explicitly, because they point to the wrong location.

Note: This is a fix, that should allow omnigres to only require the first line about pg_config. However, it currently still breaks the otherwise succeeding build in that PR with, what I suspect, an upstream bug in their cmake files. I still think we should do this, because it's the correct thing to do.

(review with whitespace disabled, most of that is just indentation)

## Things done

- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/407920
base-commit: b79eb631151c96e5560e2ee315fe3ace0e8a19e1
