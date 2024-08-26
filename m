From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zeromq` package is missing optional features provided by other distributions
Date: Mon, 26 Aug 2024 17:06:16 +0000
Message-ID: <337508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337508
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `zeromq` package providing `libzmq` is missing several features that other distributions enable by default.

Some examples:
- Upstream Debian Packaging: https://github.com/zeromq/libzmq/blob/1f4dd54f94009cb57bb68bfc856edc1c0bd3df06/packaging/debian/rules#L46
- Arch Linux Packaging: https://gitlab.archlinux.org/archlinux/packaging/packages/zeromq/-/blob/main/PKGBUILD?ref_type=heads#L53-67
- Fedora Packaging: https://src.fedoraproject.org/rpms/zeromq/blob/rawhide/f/zeromq.spec#_70

Features like `ENABLE_CURVE` and `WITH_LIBSODIUM` should probably be enabled by default. I was expecting curve support from the package and even saw `libsodium` in the package's inputs, yet I ran into an `ENOTSUP` on `zmq_curve_keypair`.
- See the unused `libsodium` input: https://github.com/NixOS/nixpkgs/blob/31fb372aa93926f3e05401c7474cc560e197c765/pkgs/development/libraries/zeromq/4.x.nix#L7
- See the ENOTSUP error here: https://libzmq.readthedocs.io/en/latest/zmq_curve_keypair.html

### Expected behavior

An we should probably provide build options similar to the upstream RHEL packaging. See https://github.com/zeromq/libzmq/blob/1f4dd54f94009cb57bb68bfc856edc1c0bd3df06/packaging/redhat/zeromq.spec#L184-L193

Most should probably be enabled by default.

### Notify maintainers

@fpletz

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337508
