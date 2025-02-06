From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetch-cargo-vendor-util.py` doesn't use proxies
Date: Thu, 06 Feb 2025 13:00:03 +0000
Message-ID: <379829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379829
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The latest staging-next cycle lands https://github.com/NixOS/nixpkgs/pull/378288, introduced `rustPlatform.fetchCargoTarball is deprecated` warning.

During the migration process, I noticed that `$pname-vendor-staging` drv took unusually long time to complete on my own computer. Upon a closer look I found out that the requests to `crates.io` didn't go through my proxy program, and throttled by the national firewall.

The fetch-cargo-vendor script (https://github.com/NixOS/nixpkgs/blob/4f58a2a9c159576b8fb0ce0e40800aa836ec1481/pkgs/build-support/rust/fetch-cargo-vendor-util.py) uses `requests` library, which seems to need some manual wiring in order to support proxy environment variables.

### Steps to reproduce

0. Sits behind a national firewall
1. Set `useFetchCargoVendor = true;`
2. Watch the `$pname-vendor-staging` builds slowly

### Expected behaviour

It should obey user's proxy configuration

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250206.550e11f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/jikwlrw0jza2k220nfc3zhgyni1j2mcl-source`

### Notify maintainers

- @TomaSajt : Since you implemented the script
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379829
