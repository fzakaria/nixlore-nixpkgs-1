From: "VictorEngmarkHexagon" <VictorEngmarkHexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cachix-watch-store: `cachix watch-store` running after removing service and redeploying
Date: Wed, 30 Apr 2025 13:46:26 +0000
Message-ID: <403058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403058
X-GitHub-Login: VictorEngmarkHexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I had to change from using cachix-watch-store to using a post-build hook for reasons, but noticed that after removing the `services.cachix-watch-store` section of the configuration and re-deploying, the service was not properly cleaned up:

```console
$ ps wafux | grep cachix
64141    1216006  0.6  0.5 1076853668 162668 ?   Sl   Apr29   8:33 /nix/store/[…]-cachix-1.7.5-bin/bin/cachix watch-store [redacted]
```

### Steps to reproduce

1. Configure cachix-watch-store
2. Deploy
3. Remove `services.cachix-watch-store` section of the configuration
4. Deploy

### Expected behaviour

All service processes should be killed when the service no longer exists

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.20250323.f0946fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/sr3gj4wcx3kwy0q5gcxl49ja733bqm7b-source`

### Notify maintainers

@jfroche @domenkozar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403058
