From: "eku" <eku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octave: jsonencode(...PrettyPrint...) leads to warning
Date: Wed, 22 Nov 2023 07:56:40 +0000
Message-ID: <269136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269136
X-GitHub-Login: eku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to the Octave documentation of [jsonencode](https://docs.octave.org/latest/JSON-data-encoding_002fdecoding.html) the function supports pretty printing of the json data. Unfortunately this does not work with the version of octave build for Nix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. start octave
2. input at prompt `jsonencode ([true; false], "PrettyPrint", true)`
3. get `warning: jsonencode: support for the "PrettyPrint" option of RapidJSON was unavailable or disabled when Octave was built`

### Expected behavior
jsondecode fully supports option `PrettyPrint`.

### Screenshots
N/A

### Additional context
I couldn't figure out whether the Octave or RapidJSON package was built incorrectly.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.20230907.4f77ea6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - channels(user): `""`
 - nixpkgs: `/nix/store/splp4lqr6n115q125nhqk2qmg81hsk1r-source`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269136
