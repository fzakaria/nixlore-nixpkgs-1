From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/i18n: versioned locale archive does not contain user-specified locales
Date: Tue, 01 Apr 2025 13:07:23 +0000
Message-ID: <395172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395172
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

NixOS' glibc includes a versioned locale archive patch.

The versioned locale environment variable does not have the locales specified in `i18n.supportedLocales`, so I can't use any locales besides the defaults.

### Steps to reproduce

It's worth noting that I can't get a `LOCALE_ARCHIVE_2_27` environment variable on a different test configuration. I don't really know where it comes from anyway, but it may be due to `system.stateVersion` (just guessing).

1. `i18n.supportedLocales = options.i18n.supportedLocales.default ++ [ "ja_JP.UTF-8/UTF-8" ];`

Now:
```
$ grep ja_JP /run/current-system/sw/lib/locale/locale-archive
grep: /run/current-system/sw/lib/locale/locale-archive: binary file matches
$ locale -a
C
C.utf8
POSIX
en_US.utf8
$ grep ja_JP "${LOCALE_ARCHIVE_2_27}"
<empty>
```
### Expected behaviour

I should be able to use the locales in `i18n.supportedLocales`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05pre776537.52faf482a388`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@georgyo (as last person who touched the glibc locale patch)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395172
