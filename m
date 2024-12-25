From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: nginx.resolver.ipv6 defaults to `true` even if `networking.enableIPv6` is `false`
Date: Wed, 25 Dec 2024 00:46:30 +0000
Message-ID: <368034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368034
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`nginx.resolver.ipv6` setting in nginx NixOS module is always set to true by default even if IPv6 is disabled on the networking level.

This then can give pretty cryptic and intermittent failures when using it for proxying or whatever else.

## Steps To Reproduce

Steps to reproduce the behavior:

Set `networking.enableIPv6 = false`. Set something in `services.nginx.resolver.addresses`. Check the generated nginx config and note that it doesn't add `ipv6=off` to resolver line.

## Expected behavior

It should probably `ipv6=off` automatically, especially as we already have the `enableIPv6` value visible in the module and used for other stuff.

## Metadata

I'm on
```
      url = "https://github.com/NixOS/nixpkgs/archive/5ae933ec0d684e382ee12971de262583524e4538.tar.gz";
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368034
