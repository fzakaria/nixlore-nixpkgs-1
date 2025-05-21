From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/i18n: LANGUAGE is not processed properly
Date: Wed, 21 May 2025 06:52:17 +0000
Message-ID: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Recently commit 263297b4e5d3aa820be4b98e20e00a40e33aa4e7 (from https://github.com/NixOS/nixpkgs/pull/408307) landed. Please read its commit message for context, which is perfectly valid.

However, LANGUAGE is quite a bit different from other locale variables in that it is a list, and so it needs to be parsed. E.g. I have:
```
LANGUAGE=fr_FR;en_GB;C
```
which means to use French French translations first, falling back to British English if available, and if not, then American English (C).

i18n now doesn’t exclude LANGUAGE, but it also treats the value of LANGUAGE as just one locale, so I get an error like this:
```
Error: unsupported locales detected:
fr_FR;en_GB;C/UTF-8
```

### Steps to reproduce

Set `i18n.extraLocaleSettings.LANGUAGE`‌ to a list like in the bug description.

### Expected behaviour

The module should parse LANGUAGE as a list and compile each one.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.11 (Xantusia), 25.11pre802366.292fa7d4f651`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nvw9cf1nffldxzahsbiv7jgfp832i26b-nixos/nixos`

### Notify maintainers

@doronbehar (made relevant change)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409306
