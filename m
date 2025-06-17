From: "LeaderbotX400" <LeaderbotX400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet 9: Miss-match between `dotnetCorePackages.dotnet_9.sdk` and `dotnet-sdk_9`
Date: Tue, 17 Jun 2025 22:39:16 +0000
Message-ID: <417670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417670
X-GitHub-Login: LeaderbotX400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When installing dotnet 9 via `dotnetCorePackages.dotnet_9.sdk`  you get version `9.0.106` with commit `3d441471e6`

While `dotnet-sdk_9`, which appears to build from the same source, is version `9.0.204` commit `23062858b9`

### Steps to reproduce

```bash
nix run nixpkgs#dotnetCorePackages.dotnet_9.sdk -- --info
```

```bash
nix run nixpkgs#dotnet-sdk_9 -- --info
```

### Expected behaviour

Versions should match

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Using a flake with the unstable branch.

I can't use `dotnet-sdk_9` due to #226107

Same with any `dotnetCorePackages.sdk_*` as they run into the same issue that `dotnetCorePackages.dotnet_9.sdk` fixes

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.6.5) 2.29.0`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`

### Notify maintainers

@corngood 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417670
