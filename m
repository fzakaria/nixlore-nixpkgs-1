From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lldb_18
Date: Tue, 11 Feb 2025 21:17:21 +0000
Message-ID: <381282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381282
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

git clone --depth 1 https://github.com/NixOS/nixpkgs.git --branch nixos-unstable
git rev-parse nixos-unstable

`a79cfe0ebd24952b580b1cf08cd906354996d547`

nix-build -A lldb_18 

```
ERROR: noBrokenSymlinks: the symlink /nix/store/x9di4fw3vjvkcwhzj2v4ckwcps4hp5hw-lldb-18.1.8-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/x9di4fw3vjvkcwhzj2v4ckwcps4hp5hw-lldb-18.1.8-lib/bin/lldb-argdumper
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287102302

### Relevant log output

```console
ERROR: noBrokenSymlinks: the symlink /nix/store/x9di4fw3vjvkcwhzj2v4ckwcps4hp5hw-lldb-18.1.8-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/x9di4fw3vjvkcwhzj2v4ckwcps4hp5hw-lldb-18.1.8-lib/bin/lldb-argdumper
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

There appears to be a more recent hydra that was manually stopped [here](https://hydra.nixos.org/build/289007773).

This may be related, or at least it somewhat looks similar, to closed issue #[380196](https://github.com/NixOS/nixpkgs/issues/380196) on lldb_19. I was unsure if it would have been appropriate to add this to a closed issue.


[build.log](https://github.com/user-attachments/files/18758586/build.log)


### System metadata

`nix-shell -p nix-info --run "nix-info -m"`
  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m4wcdchjxw2fdyzjp8i6irpc613pchkr-source`

### Notify maintainers

There a several maintainers but @RossComputerGuy seemed active on #380196 and so, if this was opened in error and should have been appended to #380196, I will, of course, take guidance from @RossComputerGuy or other package maintainer. I did check "not a duplicate" below but I am unsure if this would truly qualify as a duplicate. That issue was for lldb_19 and this is lldb_18, but again very similar.


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381282
