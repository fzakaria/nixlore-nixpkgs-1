From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option: use the Nix C API, reduce maintenance burden
Date: Thu, 14 Nov 2024 13:56:01 +0000
Message-ID: <355914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355914
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the problem

The `nixos-option` command is a C++ program that links against the Nix libraries using the C++ interface which has no stability promise.

Nix has a C API, which isn't quite done, but already more stable in terms of interface changes.

Changing `nixos-option` to use the C API will significantly reduce maintenance when Nix is updated, and it would validate the C API.

This may need additions to the C API. Until the C API is sufficiently complete for `nixos-option`, we may rely on conversions between the C and C++ types. These conversions should be part of the existing C++ "public" interface, but I'm not entirely sure.
Depending on both C and C++ APIs is already a release-worthy improvement.

## Additional context

- [C API](https://nixos.org/manual/nix/unstable/c-api)
- https://github.com/NixOS/nixpkgs/pull/355745
- Tracked in the C API milestone with https://github.com/NixOS/nix/issues/11883

## Metadata

## Notify maintainers

- `[ ]`
- @Mic92 by association

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355914
