From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meilisearch: missing language tokenization support
Date: Wed, 27 Nov 2024 21:59:22 +0000
Message-ID: <359684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359684
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The current Meilisearch package is built without optional Cargo features, which limits its functionality. Specifically, the default features include a mini dashboard that requires downloading resources from the internet. Currently, we have:
```
# Default features include mini dashboard which downloads something from the internet.
buildNoDefaultFeatures = true;
```
Building without default features not only disables the mini dashboard but also removes language tokenization support for languages other than English. This makes NixOS builds of Meilisearch have significantly worse language support. After discussing with the upstream maintainers, they do not recommend building Meilisearch without optional features.

However, simply disabling `buildNoDefaultFeatures` complicates the build process, as it introduces a dependency on the lindera-unidic Cargo package, which also downloads a file during the build. The pagefind package has addressed a similar issue in an interesting way: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/pagefind/default.nix#L170

When I tried to implement a similar solution for the Meilisearch package, I encountered a cryptic error about a missing Cargo.lock file. I may not be fully familiar with Rust packaging, so any guidance or suggestions from the community would be greatly appreciated!

Thank you!

## Steps To Reproduce

Steps to reproduce the behavior:

1. ...
2. ...
3. ...

## Expected behavior

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@happysalada @bbenno

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359684
