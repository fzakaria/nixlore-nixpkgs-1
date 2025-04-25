From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spamassassin
Date: Fri, 25 Apr 2025 12:31:05 +0000
Message-ID: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

1. Run `nix-build '<nixpkgs>' -A evolution`
2. Build fails on spamassassin

Can be reproduced on master.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/295361979

### Relevant log output
```console
===(    1648;39  0/3  11/49  18/52   16/110   5/93   5/93   9/10... )===        Not found: firstline =  Return-Path: sb55sb55@yahoo.com at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
        Not found: endsinnums =  TEST_ENDSNUMS at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
        Not found: noreal =  TEST_NOREALNAME at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
        Not found: flag =  X-Spam-Flag: YES at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
        Not found: stars =  X-Spam-Level: ********** at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
        Not found: status =  X-Spam-Status: Yes, score= at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
Output can be examined in: log/spamd_ssl.EU8at8/d.spamd_ssl/out.0
# Looks like you failed 6 tests of 9.

...

Test Summary Report
-------------------
t/spamd_ssl.t                   (Wstat: 1536 (exited 6) Tests: 9 Failed: 6)
  Failed tests:  2, 4-5, 7-9
  Non-zero exit status: 6
Files=216, Tests=3673, 311 wallclock secs ( 1.43 usr  0.32 sys + 178.99 cusr 65.93 csys = 246.67 CPU)
Result: FAIL
Failed 1/216 test programs. 6/3673 subtests failed.
```
### Additional context

Evolution can be overriden to be built successfully with

    pkgs.evolution.overrideAttrs(old: { cmakeFlags = [ "-DENABLE_AUTOAR=OFF" "-DENABLE_YTNEF=OFF" "-DWITH_BOGOFILTER=${pkgs.bogofilter}/bin/bogofilter" "-DWITH_OPENLDAP=${pkgs.openldap}" ]; })

Possibly an intermittent issue, see also #361245, #369015, #305683, #243129.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.716947.26d499fc9f1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - channels(yl3dy): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@qknight @alyssais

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401737
