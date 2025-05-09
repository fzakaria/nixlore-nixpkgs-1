From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] workflows/editorconfig: drop and move to treefmt
Date: Fri, 09 May 2025 19:05:58 +0000
Message-ID: <405684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405684
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have `treefmt` running for `nixfmt`, so it's easy to just add another formatter to it. This gives a much better UX, because all formatting errors are reported through the same channel.

It also saves us one CI job, which takes most of the time to just set up the machine, clone the repo and download Nix - while doing a minimum of actual work.

Total execution time for treefmt is ~10% slower:
- 39s only nixfmt
- 43s nixfmt + editorconfig-checker

Also, because we're not checking only changed files anymore, we're not going to have editorconfig failures sneak in over time as they did before.

Some raw numbers (AMD Ryzen 9 3950X 16-Core):

```
Benchmark 1: treefmt --ci
  Time (mean ± σ):     42.621 s ±  0.592 s    [User: 567.085 s, System: 30.949 s]
  Range (min … max):   41.897 s … 43.668 s    10 runs
```

```
Benchmark 2: treefmt --ci -f nixfmt
  Time (mean ± σ):     38.886 s ±  0.405 s    [User: 447.413 s, System: 12.945 s]
  Range (min … max):   38.052 s … 39.348 s    10 runs
```

```
Benchmark 3: treefmt --ci -f editorconfig-checker
  Time (mean ± σ):      6.963 s ±  0.139 s    [User: 116.637 s, System: 13.147 s]
  Range (min … max):    6.579 s …  7.035 s    10 runs
```

[Actions Performance Metrics](https://github.com/NixOS/nixpkgs/actions/metrics/performance) (avg run time):
- `editorconfig-v2.yml`: 54s
- `check-nix-format.yml`: 2m 24s

This will most likely have minimal effect on the runtime of the `check-format` workflow, but save the whole `editorconfig-v2` workflow.

## Things done

Tested locally.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405684
base-commit: e59c1b4f9d7fdd6f01b22f4eca9d504e9eb2998f
