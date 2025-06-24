From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unicode-paracode: does not work since latest python update
Date: Tue, 24 Jun 2025 04:05:40 +0000
Message-ID: <419447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419447
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Any attempt to use `unicode` CLI fails, at least on aarch64-darwin. A few days ago, it worked fine.

https://github.com/garabik/unicode/issues/26 is likely related.

### Steps to reproduce
```console
$ nix flake info nixpkgs
warning: 'nix flake info' is a deprecated alias for 'nix flake metadata'
Resolved URL:  path:/nix/store/6nlilasx4qlnmxlcg0ydbpaz51xcm4s9-source?lastModified=1750386251&narHash=sha256-1ovgdmuDYVo5OUC5NzdF%2BV4zx2uT8RtsgZahxidBTyw%3D&rev=076e8c6678d8c54204abcb4b1b14c366835a58bb
Locked URL:    path:/nix/store/6nlilasx4qlnmxlcg0ydbpaz51xcm4s9-source?lastModified=1750386251&narHash=sha256-1ovgdmuDYVo5OUC5NzdF%2BV4zx2uT8RtsgZahxidBTyw%3D&rev=076e8c6678d8c54204abcb4b1b14c366835a58bb
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/6nlilasx4qlnmxlcg0ydbpaz51xcm4s9-source
Revision:      076e8c6678d8c54204abcb4b1b14c366835a58bb
Last modified: 2025-06-19 19:24:11
Fingerprint:   01ebeed5e2785fd6627b08355a5248cc815617e916015b7f908c3dfa8be7edaf

$ nix run nixpkgs#unicode-paracode -- z
Traceback (most recent call last):
  File "/nix/store/p2k33604fkg98sxfa0r5kv6i367k32y2-unicode-2.9/bin/.unicode-wrapped", line 1067, in <module>
    main()
    ~~~~^^
  File "/nix/store/p2k33604fkg98sxfa0r5kv6i367k32y2-unicode-2.9/bin/.unicode-wrapped", line 1064, in main
    print_characters(processed_args, options.maxcount, format_string, options.query_wikipedia, options.query_wiktionary)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p2k33604fkg98sxfa0r5kv6i367k32y2-unicode-2.9/bin/.unicode-wrapped", line 724, in print_characters
    opt_uppercase = '\n{green}Uppercase:{default} {ord_uppercase:04X}'.format(**locals())
KeyError: 'green'
```
I didn't do a proper bisection, but it fails for a random commit from Jun 20 and succeeds for a random commit from Jun 16:
```console
$ nix run github:nixos/nixpkgs/589374d#unicode-paracode -- z
Traceback (most recent call last):
  File "/nix/store/p2k33604fkg98sxfa0r5kv6i367k32y2-unicode-2.9/bin/.unicode-wrapped", line 1067, in <module>
    main()
    ~~~~^^
  File "/nix/store/p2k33604fkg98sxfa0r5kv6i367k32y2-unicode-2.9/bin/.unicode-wrapped", line 1064, in main
    print_characters(processed_args, options.maxcount, format_string, options.query_wikipedia, options.query_wiktionary)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p2k33604fkg98sxfa0r5kv6i367k32y2-unicode-2.9/bin/.unicode-wrapped", line 724, in print_characters
    opt_uppercase = '\n{green}Uppercase:{default} {ord_uppercase:04X}'.format(**locals())
KeyError: 'green'
$ nix run github:nixos/nixpkgs/a95d486#unicode-paracode -- z
U+007A LATIN SMALL LETTER Z
UTF-8: 7a UTF-16BE: 007a Decimal: &#122; Octal: \0172
z (Z)
Uppercase: 005A
Category: Ll (Letter, Lowercase); East Asian width: Na (narrow)
Bidi: L (Left-to-Right)
```
### Expected behaviour

The program is supposed to return something useful

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/un/unicode-paracode/package.nix

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/6nlilasx4qlnmxlcg0ydbpaz51xcm4s9-source`

### Notify maintainers

@woffs @kilianar @dtzWill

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419447
