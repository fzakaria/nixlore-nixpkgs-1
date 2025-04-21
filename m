From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qt5.qtsvg. Qt introduced by sdl3 dependency.
Date: Mon, 21 Apr 2025 06:52:01 +0000
Message-ID: <400479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400479
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

on either master or nixos-unstabe branches:

`nix build .#pkgsCross.aarch64-multiplatform.qt5.qtsvg`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix build .#pkgsCross.aarch64-multiplatform.qt5.qtsvg
error: build of '/nix/store/7zlhgvjaxmxvbpmsqy3p2dmm9cjx8lnf-qtsvg-aarch64-unknown-linux-gnu-5.15.16.drv' on 'ssh://bmg@vedenemo-builder' failed: builder for '/nix/store/7zlhgvjaxmxvbpmsqy3p2dmm9cjx8lnf-qtsvg-aarch64-unknown-linux-gnu-5.15.16.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/wwk0nvclvrsrlcqpmrydd1nrq9jn9529-qtbase-aarch64-unknown-linux-gnu-5.15.16-dev
       >     /nix/store/k5yna85kyy3z0lfhfb3p69j21q17zprn-qtbase-5.15.16-dev
       For full logs, run 'nix log /nix/store/7zlhgvjaxmxvbpmsqy3p2dmm9cjx8lnf-qtsvg-aarch64-unknown-linux-gnu-5.15.16.drv'.
error: builder for '/nix/store/7zlhgvjaxmxvbpmsqy3p2dmm9cjx8lnf-qtsvg-aarch64-unknown-linux-gnu-5.15.16.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/wwk0nvclvrsrlcqpmrydd1nrq9jn9529-qtbase-aarch64-unknown-linux-gnu-5.15.16-dev
       >     /nix/store/k5yna85kyy3z0lfhfb3p69j21q17zprn-qtbase-5.15.16-dev
       For full logs, run:
         nix log /nix/store/7zlhgvjaxmxvbpmsqy3p2dmm9cjx8lnf-qtsvg-aarch64-unknown-linux-gnu-5.15.16.drv
```

### Additional context

https://github.com/NixOS/nixpkgs/issues/269756

very much the same as the above linked issue. However, this has only been introduced in the last week, so not reawakening that older issue.

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`

### Notify maintainers

@alyssais, @evythedemon,  @nadiaholmquist, @grimmauld, @marcin-serwin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400479
