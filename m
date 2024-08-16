From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Fri, 16 Aug 2024 03:54:53 +0000
Message-ID: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I started seeing this message when building derivations on Darwin:

```
install: skipping file '/dev/fd/63', as it was replaced while being copied
```

Multiple times, in multiple phases.

It also happens in ofborg. See for example: https://github.com/NixOS/nixpkgs/pull/334542/checks?check_run_id=28783170448

### Steps To Reproduce
Steps to reproduce the behavior:

- Build a derivation on Darwin. It happens with any derivation as I have been doing multiple `nixpkg-review`s

### Expected behavior

There should not be any error message related to `install`. It may be innocuous so far but I'd rather not see errors.


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(smancill): `"darwin, nixpkgs-23.11-darwin, unstable"`
 - nixpkgs: `/Users/smancill/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335016
