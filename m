From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresqlPackages: `override` is not supported
Date: Fri, 25 Apr 2025 17:23:15 +0000
Message-ID: <401819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401819
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`postgresqlPackages.override` does exist. The behavior is different from other language packages.

This issue is created because of a request from https://github.com/NixOS/nixpkgs/pull/380342#issuecomment-2825817064

### Steps to reproduce

```
$ nix repl 
Nix 2.28.1
Type :? for help.
nix-repl> :l .
Added 24437 variables.
nix-repl> luaPackages.override
{
  __functionArgs = { ... };
  __functor = «lambda __functor @ /home/nixos/nixpkgs/lib/trivial.nix:989:17»;
}

nix-repl> javaPackages.override
{
  __functionArgs = { ... };
  __functor = «lambda __functor @ /home/nixos/nixpkgs/lib/trivial.nix:989:17»;
}

nix-repl> pythonPackages.override
{
  __functionArgs = { ... };
  __functor = «lambda __functor @ /home/nixos/nixpkgs/lib/trivial.nix:989:17»;
}

nix-repl> postgresqlPackages.override
error: attribute 'override' missing
       at «string»:1:1:
            1| postgresqlPackages.override
             | ^
```

### Expected behaviour

`postgresqlPackages.override` should exist, like other language packages


### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.84.1-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250415.dd30fd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(nixos): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/store/dzpxdkx78xfs8y7hxgs7fjki07y8sbfq-source`


### Notify maintainers

@ma27 @wolfgangwalther 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401819
