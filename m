From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong meta.position for makeSetupHook without `meta`
Date: Tue, 06 Aug 2024 20:14:24 +0000
Message-ID: <332815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332815
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calling `makeSetupHook` without the `meta` attrset leads to `meta.position` being in `runCommandWith`:
https://github.com/NixOS/nixpkgs/blob/4e20e8da22c5750b5b656aeac1a343744a2a1e51/pkgs/by-name/au/autoAddDriverRunpath/package.nix#L1-L6
```console
% nix eval --json nixpkgs\#autoAddDriverRunpath.meta.position
"/nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/build-support/trivial-builders/default.nix:68"
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to NixOS Search
2. Look up any setup hook without the `meta` attrset (e.g. `autoAddDriverRunpath`)
3. The source link points to `runCommandWith`

### Expected behavior
The source link should point to the file where `makeSetupHook` is called

### Additional context
Add any other context about the problem here.

### Notify maintainers

@ncfavier You authored PRs related to meta.position

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20240731.9f918d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos"`
 - channels(axel): `""`
 - nixpkgs: `/nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332815
