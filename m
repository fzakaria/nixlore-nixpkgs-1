From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffoscope
Date: Fri, 19 Jul 2024 05:08:23 +0000
Message-ID: <328350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328350
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *diffoscope*

### Build log

[Full log](https://gist.github.com/panchoh/d39606af28786e3c34e8ebc7283bc506)
```
❯ nix build .#diffoscope
error: builder for '/nix/store/gy75y3hyqci2cwr1xzvbp230fwabwzb3-diffoscope-271.drv' failed with exit code 1;
       last 10 log lines:
       > tests/comparators/test_jpeg_image.py:87: AssertionError
       > ----------------------------- Captured stderr call -----------------------------
       > WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"
       >
       > =========================== short test summary info ============================
       > FAILED tests/comparators/test_jpeg_image.py::test_has_visuals - assert 1 == 2
       >  +  where 1 = len([<Difference Image content -- Image content []>])
       >  +    where [<Difference Image content -- Image content []>] = <Difference /build/diffoscope-271/tests/data/test1.jpg -- /build/diffoscope-271/tests/data/test2.jpg [<Difference Image content -- Image content []>]>.details
       > = 1 failed, 679 passed, 38 skipped, 5 deselected, 1 xfailed, 1 xpassed in 52.00s =
       > /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/gy75y3hyqci2cwr1xzvbp230fwabwzb3-diffoscope-271.drv'.
```
### Additional context

From what I read in the build log, it seems that ImageMagick v7 has changed its cli interface a bit.  Maybe we can depend on  `imagemagick6` until upstream catches up.

### Notify maintainers

@dezgeg @danielfullmer @raitobezarius

### Metadata

Build failure still present at c3e7bd26c8e281a677d444913663e1244d5e9d66.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11.20240716.ad0b5ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328350
