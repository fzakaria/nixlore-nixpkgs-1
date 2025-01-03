From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: isponsorblocktv: relaxed aiohttp dependency causes runtime error
Date: Fri, 03 Jan 2025 07:43:59 +0000
Message-ID: <370525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370525
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

when trying to install isponsorblocktv at the moment, you get a aiohttp dependency that isn't `==3.9.5` which causes the following bug and makes the program not able to run without errors:
https://github.com/aio-libs/aiohttp/issues/8555

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix run nixpkgs#isponsorblocktv # (after having a set up config)

## Expected behavior

the program doesn't generate a runtime error due to a dependency issue

## Additional context

I tried to fix it myself using overrides but I'm not familiar with python3Packages enough to make that work.
What doesn't work is removing aiohttp from `pythonRelaxDeps`: In this case it correctly stops the program from being built.

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.20241228.9f94733`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(benny): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/hq74z1248f21rs5lcig5hmpqn08lv9n8-source`
```

## Notify maintainers

@lukegb @pbsds 
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370525
