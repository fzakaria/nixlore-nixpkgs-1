From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow pre-/post-releases in pythonRuntimeDepsCheckHook
Date: Fri, 05 Apr 2024 01:16:06 +0000
Message-ID: <301698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301698
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In its current implementation, `python-runtime-deps-check-hook.py` instantiates a `Requirement` from `packaging.requirements`, which has a `SpecifierSet` with `prereleases=False`. https://packaging.pypa.io/en/stable/requirements.html

Because of this, several Python packages within nixpkgs cause this hook to fail. One example is `psycopg.optional-dependencies.pool`. Upstream keeps the version at "x.y.dev1" except on release tags, but `psycopg-pool` is built from the release tag of `psycopg`.

In practice, that means that building any python package with any `~=` or `>=` version specifiers for `psycopg-pool`, or any other python library with a version in nixpkgs like `x.y.a2`, `n.m.beta`, etc., will fail. (I'm not sure why the `packaging` package behaves like this, since it seems obvious that `3.0.0.dev1 >= 2.0` is true, so I might raise an issue there).

Unfortunately, you can't override the version specifier set of a `Requirement`, so the hook implementation would need to be slightly refactored to use a `SpecifierSet` with the parameter `prereleases=True`: https://packaging.pypa.io/en/stable/specifiers.html.

I'm not sure if there's a better way to approach this, or if it makes more sense to generally try to avoid prerelease versions in nixpkgs, but this is currently breaking a build for me so I wanted to raise it. Thanks for your attention!

This issue was previously mentioned by @mweinelt at https://github.com/NixOS/nixpkgs/pull/270457#issuecomment-1830086703, but the implementation was kept and the package in question was updated to a non-prerelease version.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301698
