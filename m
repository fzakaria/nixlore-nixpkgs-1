From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: stop using package parameters to control build options
Date: Fri, 15 Nov 2024 02:07:04 +0000
Message-ID: <356058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356058
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [python package](https://github.com/NixOS/nixpkgs/blob/cea28c811faadb50bee00d433bbf2fea845a43e4/pkgs/development/interpreters/python/cpython/default.nix) currently uses non-standard parameters to control build options. However, a number of these have actually become standard nix environment variables that should be looked up at build time. Specifically:

- https://github.com/NixOS/nixpkgs/blob/cea28c811faadb50bee00d433bbf2fea845a43e4/pkgs/development/interpreters/python/cpython/default.nix#L75-L76 corresponds to the environment variable `NIX_ENFORCE_PURITY`
- https://github.com/NixOS/nixpkgs/blob/cea28c811faadb50bee00d433bbf2fea845a43e4/pkgs/development/interpreters/python/cpython/default.nix#L65-L67 corresponds to the (inverse of the) environment variable `NIX_ENFORCE_NO_NATIVE`

Additionally:

- https://github.com/NixOS/nixpkgs/blob/cea28c811faadb50bee00d433bbf2fea845a43e4/pkgs/development/interpreters/python/cpython/default.nix#L69-L70 appears to have no more reason to exist, and
- https://github.com/NixOS/nixpkgs/blob/cea28c811faadb50bee00d433bbf2fea845a43e4/pkgs/development/interpreters/python/cpython/default.nix#L72-L73 should probably be in a `let`, as I can't see a good reason to want to manually disable it.
- https://github.com/NixOS/nixpkgs/blob/cea28c811faadb50bee00d433bbf2fea845a43e4/pkgs/development/interpreters/python/cpython/default.nix#L60 should be replaced by `finalAttrs.stdenv.hostPlatform.isStatic`

## Notify maintainers

@mweinelt @natsukium

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356058
