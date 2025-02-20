From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: home-assistant (caused by uv upgrade 0.6.1 -> 0.6.2)
Date: Thu, 20 Feb 2025 23:18:22 +0000
Message-ID: <383777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383777
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Checkout master or unstable (I tested with f9b81f4f84a7819b5d26518ee8878e0720b0b3a5) and `nix build .#home-assistant`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
I am unable to find the build for this in hydra. Searching for "home-assistant" shows the wrong results like "nixpkgs:trunk:python313Packages.home-assistant-chip-core.aarch64-linux" and "nixos:gcc-7:home-assistant.x86_64-linux" (home-assistant build from 2018?), and attempting to search for "home-assistant.x86_64-linux" results in 500 Internal Server Error

DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR:  canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%home-assistant.x86_64-linux%', 2='10'] at /nix/store/ck1fn1nmdn2565fcwii0r0f6phv9h9hg-hydra-0.1.20250216.c3b6e7b/libexec/hydra/lib/Hydra/Controller/Root.pm line 518

Hydra 0.1.20250216.c3b6e7b (using nix-2.24.8 and nix-eval-jobs-2.26.0).
```

### Additional context

I'm pretty sure the hydra build is failing because the derivation isn't in cache.nixos.org, but I couldn't find it because the hydra interface is borked.

I bisected to b1b6bcd1fe90d00bfe16ba78ce029e43b8ce5909 (`uv: 0.6.1 -> 0.6.2`).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.20250116.3355599`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/ssb9k7dwd7f5ln1j0lqbsgc5y78dpq1a-source`

### Notify maintainers

@fabaff @mweinelt @Mic92 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383777
