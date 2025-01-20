From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vital: missing runtime dependency on zenity
Date: Mon, 20 Jan 2025 21:43:45 +0000
Message-ID: <375383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375383
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Vital (the synthesizer) freezes when pressing the "Import bank" button which should normally open a file explorer. I found [this thread](https://forum.vital.audio/t/solved-vital-cant-import-anything-bank-presets-wavetable-faild-load-file/11943) which indicated that this can be fixed by installing zenity. And indeed, when running Vital inside a `nix-shell -p zenity`, the problem is fixed.

This probably needs to be fixed by wrapping Vital in a wrapper that adds zenity to the $PATH.

### Steps to reproduce

1. `nix-shell -p vital`
2. run `Vital` (the command is written with a capital `V`)
3. Click "Import bank" in the hamburger menu on the top.

### Expected behaviour

File explorer should open

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.20250119.107d5ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`


### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/375383
