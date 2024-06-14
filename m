From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: literal expressions should support having a language tag
Date: Fri, 14 Jun 2024 10:47:29 +0000
Message-ID: <319796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319796
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Literal expressions `{ _type = "literalExpression"; text = ""; }` are rendered as preformatted code blocks, however there is no language metadata stored with them. This means docs cannot provide syntax highlighting for things like the `default` or `example` values.

## Proposal

Introduce a sister function `literalCode` (name TBC), along the liens of:
```nix
literalCode = lang: text: {
  _type = "literalExpression";
  _lang = lang;
  inherit text;
};
```
Any rendering code that deals with literal types can now check `literal ? _lang`, for example if converting to markdown:
```nix
code = literalCode "nix" ''
	{
	  some = "nix";
	}
'';
markdown = literalMD ''
	```${code._lang or ""}
	${code.text}
	```
'';
```
## Checklist

- [ ] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [ ] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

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
GitHub: https://github.com/NixOS/nixpkgs/issues/319796
