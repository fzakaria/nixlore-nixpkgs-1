From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.hypothesis: HealthCheck.too_slow causes spurious test failures
Date: Thu, 27 Mar 2025 07:44:08 +0000
Message-ID: <393637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393637
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Labeled as "reproducible builds" since this is a timing/performance dependent bug. Builds should be reproducible on CPUs of any speed.

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hypothesis doesn't like slow builders, failing tests with (for example):

```
hypothesis.errors.FailedHealthCheck: Data generation is extremely slow: Only produced 8 valid examples in 1.01 seconds (3 invalid ones and 0 exceeded maximum size). Try decreasing size of the data you're generating (with e.g. max_size or max_leaves parameters).
```

Also see #346728, for example

### Steps to reproduce

1. Have an overloaded/slow builder
2. Try to build a Python package using hypothesis for its test suite

### Expected behaviour

Tests should pass, independent of CPU performance

### Screenshots

_No response_

### Relevant log output

Full log https://paste.fliegendewurst.eu/GHoh6a.log

### Additional context

Proposed fix: patch https://github.com/HypothesisWorks/hypothesis/blob/master/hypothesis-python/src/hypothesis/internal/healthcheck.py to not fire HealthCheck.too_slow (and maybe others) when running in Nix builds.

### System metadata

N/A

Builds are run using the daemon.

### Notify maintainers

none :(

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393637
