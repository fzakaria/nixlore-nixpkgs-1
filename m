From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `command_not_found_handle nixf-tidy` suggests wrong package
Date: Thu, 26 Dec 2024 11:25:11 +0000
Message-ID: <368301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368301
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`command_not_found_handle nixf-tidy` suggests installing `nixd`, but that package does not provide a `nixf-tidy` command, 

## Steps To Reproduce

Steps to reproduce the behavior:

1. [Enable `command-not-found` and `nix-index`](https://gitlab.com/engmark/root/-/blob/353c4d1c9d52d7288cb2f5b04777822d9f4dba7b/modules/nix-index.nix)
1. Run `command_not_found_handle nixf-tidy`
2. Run the suggested command `nix-shell -p nixd.out --run 'nixf-tidy'`

## Actual behavior

```console
❯ nix-shell -p nixd.out --run 'nixf-tidy'
/tmp/nix-shell-1050179-0/rc: line 3: nixf-tidy: command not found
```

## Expected behavior

`nixf-tidy` should run.

## Additional context

Workaround: `nix-shell --packages nixf`

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.ee90e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/l244w5dq4777ywqinrjmbi2gknd50czl-source`

## Notify maintainers

I'm not sure whether the error is with nix-index, nixd, or some other package.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368301
