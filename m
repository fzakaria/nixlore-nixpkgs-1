From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: error with generated config
Date: Mon, 31 Mar 2025 05:05:26 +0000
Message-ID: <394799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394799
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I start a new fish shell, I get this message:
```
source: missing filename argument or input redirection
```
This bug only started happening after I ran a `nix flake update` that included the change from Fish 3.7 to 4.0

`nix flake update` output
```
    • Updated input 'nixpkgs':
        'github:nixos/nixpkgs/ba487dbc9d04e0634c64e3b1f0d25839a0a68246?narHash=sha256-WZNlK/KX7Sni0RyqLSqLPbK8k08Kq7H7RijPJbq9KHM%3D' (2025-03-03)
      → 'github:nixos/nixpkgs/698214a32beb4f4c8e3942372c694f40848b360d?narHash=sha256-hw63HnwnqU3ZQfsMclLhMvOezpM7RSB0dMAtD5/sOiw%3D' (2025-03-25)
```
I didn't change any of my config, so I'm pretty sure this is due to a change in the fish package, but I was unable to track it down with `fish --debug=config`

### Steps to reproduce

Use [this](https://gist.github.com/Samasaur1/1fdb84e2bf382b8c4cd415d7070e3445) home-manager config for fish, either with standalone home-manager or as a nixos/nix-darwin module, and then open a fish shell.

### Expected behaviour

I should not see `source: missing filename argument or input redirection`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I've seen a couple other people on Matrix experience this bug

### System metadata

I was able to replicate with all of the following:

(nix-darwin with home-manager module)
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source`
```
(nixos with home-manager module)
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250325.698214a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source`
```
(linux with standalone home-manager)
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-19-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/pi33ahfj5bl93cq57j53bvndxvkn2ywb-source`
```
(darwin with standalone home-manager)
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/nix/store/pi33ahfj5bl93cq57j53bvndxvkn2ywb-source`
```
### Notify maintainers

@adamcstephens @cole-h @winterqt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394799
