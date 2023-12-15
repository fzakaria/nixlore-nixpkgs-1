From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: `cachixTokenFile` format should be documented
Date: Fri, 15 Dec 2023 02:17:39 +0000
Message-ID: <274347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274347
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

[The documentation for `services.cachix-watch-store.cachixTokenFile`](https://github.com/NixOS/nixpkgs/blob/43edc0969821403465e12b2a2712a4b45e53fde4/nixos/modules/services/system/cachix-watch-store.nix#L22) does not explain the format of the file. The most "obvious" format is that it's what you get if you `printf '%s' "$CACHIX_AUTH_TOKEN" > token.txt`, after setting `CACHIX_AUTH_TOKEN` to the literal string value presented by the Cachix web site. But configuration files like this often have surprises:

- Would a newline at EOF be OK? More explicitly, would `echo "$CACHIX_AUTH_TOKEN" > token.txt` break it?
- Is it like a [.property file](https://en.wikipedia.org/wiki/.properties), where the name of the variable is in the file as well?
- Basically anything else ever weirder.

## Proposal

Add a synopsis and realistic-looking example to the description.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274347
