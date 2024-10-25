From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] betterbird{,-unwrapped}: drop
Date: Fri, 25 Oct 2024 15:47:37 +0000
Message-ID: <351205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351205
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is currently on a version from August 5. There have since been four further Betterbird releases in the 115 series, two of which were to update to upstream Thunderbird versions with CVEs assigned. By the time the PR updating the package to its current version was merged, it was already two Betterbird releases out of date.

A potential counterargument to the severity of this is that, as explained on the Thunderbird security advisories page, many vulnerabilities in Firefox are not practically exploitable in Thunderbird due to the lack of untrusted JavaScript execution in mail content. However, this is overly simplistic: there are circumstances in which Thunderbird opens less‐than‐fully‐trusted web content, such as to authenticate to email and chat accounts, and there are other potential avenues of exploitation like image decoders.

The maintenance state of this package on the stable branch has been worse than on unstable. 24.05 is currently on 115.9.0, a version vulnerable to the recent [arbitrary JavaScript injection bug in PDF.js](https://nvd.nist.gov/vuln/detail/CVE-2024-4367). This is a serious issue by itself, but also means that users are exposed to the other JavaScript‐related vulnerabilities present in this version even in the course of normal email reading, closing the gap between Firefox security issues and Thunderbird ones. The first Betterbird version with the fix for this bug was released on May 13, over two weeks before the 24.05 release. Users of 24.05 have had the same vulnerable version of Betterbird for its entire release cycle.

That’s not a one‐off event; 23.11 would have remained on 115.4.2, a version vulnerable to multiple high‐severity Thunderbird‐specific email encryption bugs as outlined in [MFSA 2023-55](https://www.mozilla.org/en-US/security/advisories/mfsa2023-55/) and [MFSA 2024-11](https://www.mozilla.org/en-US/security/advisories/mfsa2024-11/), if a member of the security team had not backported a version bump in https://github.com/NixOS/nixpkgs/pull/300477. That backport was merged untested, a month after the fix was merged into the unstable branch, as Sandro was not able to test the backport on stable NixOS. At the time it was merged, 23.11 had been on the same version for 5 months, despite there having been between 9 and 13 subsequent Betterbird releases depending on how you count.

These issues have been raised in the past, including by users. In June 2023, https://github.com/NixOS/nixpkgs/issues/239531 was opened, pointing out that the package had been outdated for a while. I commented on the resulting PR, https://github.com/NixOS/nixpkgs/pull/241560, to ask for confirmation that Sandro would try to keep the package up to date in all supported branches in the future, which he affirmed that he would do. Unfortunately, this has not been the case; in https://github.com/NixOS/nixpkgs/issues/251427 from August 2023, a user points out the problematic chronic nature of the package’s version lag (“Sadly the package is repeatedly out of date. I would really like to switch to betterbird but as it's internet-facing, timely updates should be ensured.”). That was before the issues with the vulnerable versions in 23.11 and 24.05. When https://github.com/NixOS/nixpkgs/issues/323169 was opened on June 28, the package was four Betterbird releases out of date and vulnerable to the PDF.js bug that had been disclosed a month and a half earlier; rather than this serious security issue being promptly addressed, the reporting user was asked to open a version bump PR but did not have the know‐how to do so. That was finally addressed by the most recent version bump PR, opened over two months later on September 2 and merged over two weeks after that (after there had already been more upstream releases, as noted earlier). When https://github.com/NixOS/nixpkgs/pull/344071 was opened in September 23 to fix an ICU‐related issue without a version bump, the package was a Betterbird release behind, with three CVEs already marked as applying to the version. That’s the version we’re still on today, after several more releases and six more CVEs.

I conclude that we should not ship this package in 24.11: it is practically guaranteed to remain on a known‐insecure version in the stable branch for an extended period of time and there does not seem to be any real effort to change this state of affairs. Given that even the version on `master` has been out of date for almost two months and reliably lags behind upstream security updates, and the commitments for security maintenance have not been met for more than a year, I think that it’s clear that we don’t have enough resources to sustain this package and that the situation is unlikely to improve sufficiently to meet our expected standard of maintenance of a downstream fork of Mozilla software that bundles an entire browser engine. Carrying this regularly‐outdated package poses real risks to users and does a disservice both to them and the reputation of the Betterbird upstream. If there is demand for an outdated Betterbird package, it would be better for it to be maintained and cached out‐of‐tree, so that we don’t give the impression that the NixOS project can support this software and keep its users safe.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351205
base-commit: df6fd680892fafdabe748fe1383abfe82047da0b
