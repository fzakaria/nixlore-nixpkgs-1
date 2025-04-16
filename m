From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/Homepage-dashboard: HOMEPAGE_ALLOWED_HOSTS must be set.
Date: Wed, 16 Apr 2025 11:44:56 +0000
Message-ID: <399175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399175
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/391235 merged in homepage 1.0.4. Homepage 1.0.0 introduced a breaking change in the form of the HOMEPAGE_ALLOWED_HOSTS environment variable, which needs to match the HOST header for a request to be allowed through. Currently the only way to pass environment variables to homepage-dashboard is through the environmentFile option, and this is meant to be just for secrets, not a mandatory option.

### Steps to reproduce

Setup homepage without setting the environmentFile option.

### Expected behaviour

Homepage loads in browser

### Screenshots

_No response_

### Relevant log output

```console
cirrus homepage[3713365]: [2025-04-16T11:27:50.351Z] error: Host validation failed for: homepage.venberg.xyz. Hint: Set the HOMEPAGE_ALLOWED_HOSTS environment variable to allow requests from this host / port.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 25.05 (Warbler), 25.05.20250414.b87080e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/836hygdkh62sqqyhamrz4y4p0xx5hfqh-source

### Notify maintainers


@jnsgruk 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/399175
