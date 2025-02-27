From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lapack (pkgsStatic)
Date: Thu, 27 Feb 2025 04:10:52 +0000
Message-ID: <385467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385467
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`pkgsStatic.lapack` fails to build on (aarch64) darwin because it attempts to access a missing field `stdenv.hostPlatform.extensions.sharedLibrary`.

This issue is nearly identical to #372554 where blas also failed static compilation due to accessing the same missing attribute under `pkgsStatic`. This was fixed in #372600.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$ nix build nixpkgs#pkgsStatic.lapack
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'lapack-static-aarch64-apple-darwin-3'
         whose name attribute is located at /nix/store/3k5qa48rvdjwk8brjd5fgx2vxficznqm-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'installPhase' of derivation 'lapack-static-aarch64-apple-darwin-3'
         at /nix/store/3k5qa48rvdjwk8brjd5fgx2vxficznqm-source/pkgs/by-name/la/lapack/package.nix:59:3:
           58|
           59|   installPhase = (
             |   ^
           60|     ''

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'sharedLibrary' missing
       at /nix/store/3k5qa48rvdjwk8brjd5fgx2vxficznqm-source/pkgs/by-name/la/lapack/package.nix:17:7:
           16|     else
           17|       stdenv.hostPlatform.extensions.sharedLibrary;
             |       ^
           18|
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/Users/axman/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@ttuegel (and pinging @FliegendeWurst who was incredibly helpful in fixing the related blas issue above)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385467
