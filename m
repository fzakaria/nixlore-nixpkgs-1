From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perlPackages.BSDResource, if run with nice level 19
Date: Tue, 08 Apr 2025 08:05:50 +0000
Message-ID: <397031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397031
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

This package's test suite tries to increase its nice level, and observe a change. https://metacpan.org/release/JHI/BSD-Resource-1.2911/source/t/setpriority.t

So building the package with a nice level of 19 (the maximum) always fails.
Granted this is a somewhat unusual setup, but it can be reproduced using `nix.daemonNiceLevel` or other means.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
t/setpriority.t ... t/setpriority.t ... 1/3                          t/setpriority.t ... Failed 1/3 subtests 
t/setrlimit.t ..... t/setrlimit.t ..... 1/19                            t/setrlimit.t ..... ok
t/times.t ......... t/times.t ......... 1/?                          t/times.t ......... ok
Test Summary Report
-------------------
t/setpriority.t (Wstat: 0 Tests: 3 Failed: 1)
  Failed test:  1
Files=9, Tests=68, 26 wallclock secs ( 0.04 usr  0.02 sys +  3.08 cusr  2.81 csys =  5.95 CPU)
Result: FAIL
Failed 1/9 test programs. 1/68 subtests failed.
make: *** [Makefile:1030: test_dynamic] Error 255
```

### Additional context

Full log https://paste.fliegendewurst.eu/bXmPJc.log

### System metadata

x64 Linux

### Notify maintainers

@de11n @invokes-su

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397031
