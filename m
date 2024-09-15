From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Sun, 15 Sep 2024 13:40:02 +0000
Message-ID: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- [x] Add functions to `lib.fetchers`, intended to deduplicate the logic needed for #325892
  - `normalizeHash` converts an attrset containing one of `hash`, `sha256`, ... into one containing `outputHash{,Algo}` ;
  - `withNormalizedHash` wraps a function with `normalizeHash`, updating its signature :
    it automatically converts a fetcher which accepts `outputHash{, Algo}` into the current convention.
  - [x] Comply with current documentation conventions.
  - [x] Optimize until there is no perf. regression, ~~and even a 6% improvement as of 582439bfc2793729823e7d993149df170be01dff.~~
- [x] Wrap `fetchRepoProject` in `withNormalizedHash`, and update `amdvlk` to use the `hash` attribute as working example.
- [x] Modify `buildBazelPackage` to accept `fetchAttrs.hash` (using `normalizedHash`) and update a few packages as working examples.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested compilation of all affected packages using `nixpkgs-review`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342072
base-commit: 981154657548ebb90ef114adf49565bd07b2e77f
