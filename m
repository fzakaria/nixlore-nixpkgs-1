From: "ARizzo35" <ARizzo35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glob expressions broken in `hardware.deviceTree.overlays.*.filter`
Date: Tue, 03 Dec 2024 05:28:37 +0000
Message-ID: <361326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361326
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Glob expressions for [hardware.deviceTree.overlays.*.filter](https://search.nixos.org/options?channel=24.11&show=hardware.deviceTree.overlays.*.filter&from=0&size=50&sort=relevance&type=packages&query=deviceTree+filter) no longer work with 24.11

## Steps To Reproduce

Steps to reproduce the behavior:

1. When using `hardware.deviceTree.overlays.*.filter = "*foo*"`, the overlay is not applied to any matching dtbs.
2. When removing the wildcards, e.g. `hardware.deviceTree.overlays.*.filter = "foo"`, the overlay is properly applied to matching dtbs containing "foo".

This looks like an issue in the way `apply_overlays.py` is parsing filenames using the filter here: https://github.com/NixOS/nixpkgs/blob/7e8382eeb16279d5db4926b13231265d2018b4f4/pkgs/os-specific/linux/device-tree/apply_overlays.py#L83

## Expected behavior

Glob expressions should be properly parsed as they were before for dt overlays.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361326
