From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.adv_cmds: ps always reports failure exit code
Date: Sun, 19 Jan 2025 00:00:05 +0000
Message-ID: <374909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374909
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`ps` always reports a failure exit code even in cases it should succeed due to hitting this `ps: time: requires entitlement` error.

### Steps to reproduce

```
$ nix-build . -A darwin.adv_cmds
$ result/bin/ps
ps: time: requires entitlement
```

### Expected behaviour

Expected to exit with success code.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Looks to be caused by a missing compilation option? https://github.com/apple-oss-distributions/adv_cmds/blob/cdf02e0cae3e27f8dae7acab14d87daa962eda1f/ps/keyword.c#L391

Related to #374907

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lixpre20240602-c55e93c`
 - nixpkgs: `/nix/store/mq2r64lsm5swkhad40wspwsb8z20lw4f-source`


### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@reckenrode @emilazy 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374909
