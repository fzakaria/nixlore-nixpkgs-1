From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncps: cache.secretKeyPath with invalid assertion
Date: Tue, 01 Apr 2025 15:56:27 +0000
Message-ID: <395214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395214
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/ncps.nix#L211 has an assertion that seems to check the local path, but the path only exists on the --target-host and I assume it should only be required to exist there.

The error message has a typo and
`config.ncps.cache.secresecretKeyPath`  
should be  
`config.ncps.cache.secretKeyPath`  

### Steps to reproduce

I tried to pass a sops secret path `config.sops.secrets.NCPSSecretKey.path` to `cache.secretKeyPath`

### Expected behaviour

Either remove the assertion or if this is possible make it check the path on the target-host

### Screenshots

_No response_

### Relevant log output

```console
error:
       Failed assertions:
       - config.ncps.cache.secresecretKeyPath=/run/secrets/NCPSSecretKey must exist but does not
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - nixpkgs: `/nix/store/fnc4632ncr5k5la19gp2gb255dx8pi9x-source`

### Notify maintainers


@kalbasit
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
GitHub: https://github.com/NixOS/nixpkgs/issues/395214
