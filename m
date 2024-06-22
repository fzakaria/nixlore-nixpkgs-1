From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot emulate appimages via binfmt
Date: Sat, 22 Jun 2024 03:21:26 +0000
Message-ID: <321654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321654
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running an appimage, packaged in nixpkgs, via `binfmt` results in:
```
bwrap: Creating new namespace failed, likely because the kernel does not support user namespaces.  bwrap must be installed setuid on such systems.
```
### Steps To Reproduce
1. Add this to the NixOS config:
```nix
boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
```
2. Run `nix build --impure --expr 'with (import ./. { system = "aarch64-linux"; }); beekeeper-studio'` (on an `x86_64-linux` machine)
3. Run `result/bin/beekeeper-studio`
3. Get error

### Expected behavior
It works

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@tpwrules @SuperSamus @pbsds
based on history of `pkgs/build-support/build-fhsenv-bubblewrap/`
though I'm not sure if this is due to the nature of the FHS env packaging or the binfmt module itself?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321654
