From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/chrony: incorrect incompatibility assertion
Date: Mon, 07 Jul 2025 22:47:03 +0000
Message-ID: <423330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423330
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

the chrony module has an assertion that does not allow one to use chrony on a system with the graphene-hardened memory allocator.

### Steps to reproduce

1. set graphene-hardened memory allocator
2. enable chrony service
3. nixos-rebuild

### Expected behaviour

the system rebuilds

### Screenshots

_No response_

### Relevant log output

```console
       error:
       Failed assertions:
       - Chrony doesn't work with the graphene-hardened memory allocator set by
       `environment.memoryAllocator.provider`.
```

### Additional context

the assertion message says

> Chrony doesn't work with the graphene-hardened memory allocator set by `environment.memoryAllocator.provider`.

by my own testing and [this comment](https://github.com/NixOS/nixpkgs/pull/416005#issuecomment-2972637271) it seems that @fpletz (who wrote the assertion) overlooked that chrony *does* work with the graphene-hardened memory allocator when the `-m` flag is not provided to chrony. that's why the the option `services.chrony.enableMemoryLocking` exists with the default that disables memory locking when the memory allocator is graphene-hardened or graphene-light.

i think this was ignorant of all the people using the graphene-hardened malloc with chrony who suddenly couldn't update or rebuild their systemd anymore without extra hacky steps.

@fpletz is also the one who created the original PR (#248247) to fix #222629

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers

@vifino @thoughtpolice 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423330
