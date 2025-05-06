From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/i18n: non UTF-8 locales are broken
Date: Tue, 06 May 2025 21:44:45 +0000
Message-ID: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Looks like #356477 also made it impossible to specify non-UTF8 locales.

### Steps to reproduce
```nix
i18n.extraLocales = ["de_DE/ISO-8859-1"];
```
### Expected behaviour

GLIBC generates the locale with ISO 8859-1 encoding. (or any other encoding that is listed in the list printed by glibc)

### Screenshots

_No response_

### Relevant log output
```console
<snip>
       > zh_TW.EUC-TW/EUC-TW \
       > zh_TW.UTF-8/UTF-8 \
       > zh_TW/BIG5 \
       > zu_ZA.UTF-8/UTF-8 \
       > zu_ZA/ISO-8859-1 \
       > Error: unsupported locales detected:
       > de_DE/ISO-8859-1/UTF-8 \
       > You should choose from the list above the error.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250503.60684da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/qha80dsjh9gx5xh6d0whk17kx8r83hkf-source`

### Notify maintainers

@musjj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404758
