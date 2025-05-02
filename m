From: "someones-github-account" <someones-github-account@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: open-webui
Date: Fri, 02 May 2025 03:42:42 +0000
Message-ID: <403524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403524
X-GitHub-Login: someones-github-account
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

Hi,
`pkgs.open-webui` fails to build for `nix-darwin` (via a flake).
I have updated nix with `nix flake update`.
The suggested fix below the error message of allowing broken packages, also fails.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Package ‘python3.11-pyhanko-0.25.3’ in /nix/store/f9wqa1xmjrvr7h9x9zaxmgmywnxj7sj3-source/pkgs/development/python-modules/pyhanko/default.nix:129 is marked as broken, refusing to evaluate.
```

### Additional context

Hydra shows only the linux version of this package, which likely explains why it is labelled as broken in the `darwin-rebuild switch --flake` error:

https://hydra.nixos.org/search?query=python3.11-pyhanko-0.25.3

Yet, open-webui is available for aarch64-darwin:

https://search.nixos.org/packages?channel=24.11&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%22aarch64-darwin%22%5D%7D&sort=relevance&type=packages&query=open-webui

and python311Packages.pyhanko is available for aarch64-darwin:

https://search.nixos.org/packages?channel=24.11&show=python311Packages.pyhanko&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%22aarch64-darwin%22%5D%7D&sort=relevance&type=packages&query=pyhanko

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/f9wqa1xmjrvr7h9x9zaxmgmywnxj7sj3-source`

### Notify maintainers


This package has no maintainers.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/403524
