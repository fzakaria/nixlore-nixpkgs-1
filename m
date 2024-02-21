From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: akkoma federation policies chapter contains wrong example + typo
Date: Wed, 21 Feb 2024 10:49:51 +0000
Message-ID: <290406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290406
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

https://nixos.org/manual/nixos/unstable/#modules-services-akkoma-federation-policies

In this chapter there is a proposed skeleton for [:mrf_simple](https://docs.akkoma.dev/stable/configuration/cheatsheet/#mrf_simple) configuration, but it ignored by akkoma as is.
Akkoma expects a list of tuples, while the proposed config uses an Elixir map.

There is also a typo in https://nixos.org/manual/nixos/unstable/#modules-services-akkoma-service-configuration where `registration_open = false` should be replaced by `registrations_open = false` (should I open a separate issue?).

## Proposal

Replace `mkMap { ... }` with `map mkTuple [ ... ]`.
For instance to reject all messages from example.com because of spam, do this:
```
reject = map mkTuple [
  ["example.com" "spam"]
];
```
instead of
```
reject = mkMap {
  "example.com" = "spam";
}
```
Using the configuration as proposed above, akkoma corretly loads the configuration and it is visible in nodeinfo.

Also, again, replace `registration_open = false` with `registrations_open = false`.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/290406
