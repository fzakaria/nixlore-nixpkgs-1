From: "CrativeMan" <CrativeMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gxml-0.20.4
Date: Mon, 19 May 2025 13:00:53 +0000
Message-ID: <408716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408716
X-GitHub-Login: CrativeMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

I am on Linux x86_64 and i updated my configuration using `sudo nix flake update` and rebuilt it with `sudo nixos-rebuild switch --flake <link_to_flake>`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/297548333

### Relevant log output
```console
error: builder for '/nix/store/xzkyqf7lwrrf2cn3plw73vs7znpardqw-gxml-0.20.4.drv' failed with exit code 1;
       last 25 log lines:
       > # End of collection tests
       > # Start of collection-parent tests
       > # Start of list tests
       > # MESSAGE: SerializationTest.vala:1612: Found Type: StoreShelf
       > # MESSAGE: SerializationTest.vala:1616: Found Type: StoreShelf
       > not ok /gxml/serialization/collection-parent/list/read - ERROR:test/serialization.p/SerializationTest.c:13874:__lambda28_: assertion failed: (found_cpu)
       > Bail out!
       > stderr:
       > **
       > ERROR:test/serialization.p/SerializationTest.c:13874:__lambda28_: assertion failed: (found_cpu)
       >
       >
       >
       > Summary of Failures:
       >
       > 10/10 serialization FAIL            0.10s   killed by signal 6 SIGABRT
       >
       > Ok:                 9
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            0
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run:
         nix log /nix/store/xzkyqf7lwrrf2cn3plw73vs7znpardqw-gxml-0.20.4.drv
error: 1 dependencies of derivation '/nix/store/5ccgs1lzsm65wd6wym3agnfl5akd42kk-planify-4.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kbgqdfjmgvm55nh0wmma1m3z4hn7cagf-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/05mv1dricnj0sgkxap3sbq8z9d5p1q09-nixos-system-nixos-25.11.20250518.292fa7d.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250510.d89fc19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/ccfwxygjrarahgfv5865x2f828sjr5h0-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408716
