From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs_22
Date: Tue, 18 Feb 2025 08:07:34 +0000
Message-ID: <383044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383044
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

```nix
environment.systemPackages = [pkgs.nodejs_22];
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289449399

### Relevant log output

```console
Failed tests:
out/Release/node /build/node-v22.14.0/test/parallel/test-http2-client-promisify-connect-error.js
make: *** [Makefile:581: test-ci-js] Error 1
```

### Additional context

It looks like this is broken on `release-24.11` due to https://github.com/NixOS/nixpkgs/commit/2a7fb0458f08f0e89c4e94f3f15ba3881d3f0dab which was not added on `master`. Last commit on `master` is https://github.com/NixOS/nixpkgs/commit/a9eac74572da24c4c1d670e1d69055c5603870d1.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.75, NixOS, 24.11 (Vicuna), 24.11.20250206.f5a32fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5bni29qxcvbqygs8asgzd7gf5vvrs6ay-source`
```

### Notify maintainers

@aduh95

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383044
