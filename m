From: "Brawl345" <Brawl345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gallery-dl
Date: Sat, 15 Feb 2025 22:43:13 +0000
Message-ID: <382427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382427
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. `nix build nixpkgs#gallery-dl` on **aarch64-darwin**

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289787418

### Relevant log output

```console
nix build github:NixOS/nixpkgs#gallery-dl
error: builder for '/nix/store/s883ayya07ix15z5gwxmja5szk4scbjx-gallery-dl-1.28.5.drv' failed with exit code 1;
       last 25 log lines:
       > E       ModuleNotFoundError: No module named 'test.results.e621'
       >
       > test/results/__init__.py:15: ModuleNotFoundError
       > =============================== warnings summary ===============================
       > test/test_job.py:357
       >   /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/test/test_job.py:357: PytestCollectionWarning: cannot collect test class 'TestExtractor' because it has a __init__ constructor (from: test/test_job.py)
       >     class TestExtractor(Extractor):
       >
       > test/test_job.py:390
       >   /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/test/test_job.py:390: PytestCollectionWarning: cannot collect test class 'TestExtractorParent' because it has a __init__ constructor (from: test/test_job.py)
       >     class TestExtractorParent(Extractor):
       >
       > test/test_job.py:406
       >   /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/test/test_job.py:406: PytestCollectionWarning: cannot collect test class 'TestExtractorException' because it has a __init__ constructor (from: test/test_job.py)
       >     class TestExtractorException(Extractor):
       >
       > test/test_job.py:415
       >   /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/test/test_job.py:415: PytestCollectionWarning: cannot collect test class 'TestExtractorAlt' because it has a __init__ constructor (from: test/test_job.py)
       >     class TestExtractorAlt(Extractor):
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/test_extractor.py::TestExtractorModule::test_categories - ModuleNotFoundError: No module named 'test.results.e621'
       > FAILED test/test_extractor.py::TestExtractorModule::test_unique_pattern_matches - ModuleNotFoundError: No module named 'test.results.e621'
       > ====== 2 failed, 233 passed, 3 skipped, 2 deselected, 4 warnings in 1.63s ======
       For full logs, run 'nix log /nix/store/s883ayya07ix15z5gwxmja5szk4scbjx-gallery-dl-1.28.5.drv'.
```

### Additional context

It builds on aarch64-linux.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/0p3h8sfhb6a7jwdq39w83y4h4p2rqgph-source`

### Notify maintainers

@dawidsowa @lucasew 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382427
