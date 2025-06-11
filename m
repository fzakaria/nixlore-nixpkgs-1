From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitcoin: Add signature verification
Date: Wed, 11 Jun 2025 17:50:12 +0000
Message-ID: <415905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415905
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The bitcoin and bitcoin-knots projects recommend that users verify the download using GPG.

For example, [this](https://bitcoincore.org/en/download/) page for Bitcoin Core explains that while dowload verification is optional, it's recommended.

Likewise, the Bitcoin Knots home page (https://bitcoinknots.org/) suggests downloads should be verified.

This is challenging on NixOS, but it's possible to get there most of the way.

For example, the electrum package has a update.nix which performs GPG verification. With this method, as long as update.nix is used to update the package, verification is performed automatically.

The method I've used is demonstrated in the sparrow and bisq2 packages. They use a `postFetch` script in the `fetchurl` which downloads the package to perform GPG verification. With this method, verification always happens automatically because the verification process must complete successfully in order for the package to build.

Given the nature of the bitcoin and bitcoin-knots packages, I believe it's important to implement a verification process. If the maintainers of these packages are interested in having a verification process akin to that in the sparrow and bisq2 packages, I don't mind doing the work and submitting a PR. Simply let me know.

### Steps to reproduce

N/A

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250527.5021516`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/v1dcpdxkc98ngwas5zdni0axfic4r8h2-source`



### Notify maintainers

@prusnak 
@roconnor 
@mmahut (Bitcoin Knots)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415905
