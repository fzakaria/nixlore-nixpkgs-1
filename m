From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Full is broken on macOS
Date: Thu, 15 Feb 2024 18:21:50 +0000
Message-ID: <289113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289113
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't install or run a shell with `python312Full` package on macOS. Same with `python311Full` and `python310Full`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On macOS run `nix shell nixpkgs#python312Full`
2. Got an error 
```
error:
       … while calling a functor (an attribute set with a '__functor' attribute)

         at /nix/store/703ww0gf0h85460pd58h0mc1g33swz4y-source/pkgs/top-level/all-packages.nix:17776:19:

        17775|   };
        17776|   python312Full = python312.override {
             |                   ^
        17777|     self = python312Full;

       … while calling a functor (an attribute set with a '__functor' attribute)

         at /nix/store/703ww0gf0h85460pd58h0mc1g33swz4y-source/lib/customisation.nix:104:43:

          103|       # Re-call the function but with different arguments
          104|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                           ^
          105|       # Change the result of the function call by applying g to it

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Bluez support is only available on Linux.
  ```

### Expected behavior
No error and a shell with python 3.12.

### Screenshots


### Additional context


### Notify maintainers

@FRidh

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289113
