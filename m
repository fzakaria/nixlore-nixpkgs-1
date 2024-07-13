From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Sat, 13 Jul 2024 08:29:14 +0000
Message-ID: <326765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of changes

[lib.network: add ipv6Addr type, mkNetworkingOption option](https://github.com/NixOS/nixpkgs/pull/326765/commits/c7c01a97fe734cb12ca56436f3e4fa8061a3fb3d) 

Add ipv6 ipv6Addr and ipv6AddrAttrs types.
Add ipv6.isValidIpStr function to be used as the ipv6Addr type checker.
Add mkNetworkingOption that uses `coercedTo` function to convert string
IP to parsed attr set ipv6AddrAttrs.

Change the design of `ipv6.fromString` function. It used to be created
to return an attrset of data like `nextAddr`, `firstAddr`, etc. But
now it returns an attrset with a string representation of the address
(default and Cidr) and contains an internal representation. That way,
other future functions like `nextAddr` can easily take such type and
create a new one, because there is no need to reparse the string.

[lib.network: add network library README.md](https://github.com/NixOS/nixpkgs/pull/326765/commits/aff0ea408c79c70e2dd20fcc4ab8351dae731294) 

README.md explains the design and purpose of the network library. At the
time of writing, IPv4 functionality is not yet merged.

Mentor: @Janik-Haag 

### Things done
- [x] Tested, as applicable:
* [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
* and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
* or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Formatted using nixfmt-rfc-style

Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326765
base-commit: c740227f9597699663756a9b5998834fc61707f1
