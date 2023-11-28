From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-direnv should not bundle nix
Date: Tue, 28 Nov 2023 22:15:09 +0000
Message-ID: <270741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270741
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `nix-direnv` derivation wraps `direnvrc` by prepending the file with `NIX_BIN_PREFIX=${pkgs.nix}`.

As a result:
- On non-NixOS system it's impossible to use nix-direnv with the system version of nix. This is very surprising and I spent an hour trying to figure out why the hell it's using some ancient version of nix.
- In NixOS it ignores `config.nix.package` and uses the default `pkgs.nix`.

In my opinion nix-direnv should work like this:
- By default it should use the system version of nix. Yes, technically `nix` is a dependency of `nix-direnv`, but you literally can't install `nixpkgs.nix-direnv` without nix, so I don't think this is a big deal.
  - Alternatively, it could first attempt to find a system nix, and then fallback to the bundled one.
- On NixOS, we could set `nix-direnv.package = pkgs.nix-direnv.override { nix = config.nix.package; }`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix-direnv
2. Add `set -x; use flake` to `.envrc`
3. Run `direnv allow` and check the trace output

### Expected behavior
nix-direnv should use the system version of nix.

### Notify maintainers

@mic92 @bbenne10 @Gerg-L @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/9lriws7wmqqbz1x1hnv4nanbmmqhkfq8-source`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270741
