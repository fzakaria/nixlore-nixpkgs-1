From: "Pacrilege" <Pacrilege@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elmPackages.elm: fails to connect to the elm package repository
Date: Thu, 05 Jun 2025 11:45:06 +0000
Message-ID: <414208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414208
X-GitHub-Login: Pacrilege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`elm install` and other commands accessing https://package.elm-lang.org/all-packages to fetch elm packages fail with the error `InternalException (HandshakeFailed (Error_Protocol "peer does not support Extended Main Secret" HandshakeFailure))`.

This is likely because the haskell tls library on versions >= 2.0.0 requires Extended Main Secret but https://package.elm-lang.org/all-packages does not support it. A possible fix would be to pin an earlier version of the haskell tls library as a dependency for elm.

### Steps to reproduce

1. Install elmPackages.elm
2. run `elm init` in a directory you don't care about
3. run `elm install BrianHicks/elm-csv` (though any string matching .+/.+ should do as an argument)

If that doesn't fail with the above error, I have misdiagnosed the issue and this bug report is moot

### Expected behaviour

`elm install BrianHicks/elm-csv` adds BrianHicks/elm-csv to the elm.json file with the current version of the package

### Screenshots

_No response_

### Relevant log output

```console
~/projects/habitable-planets via 🌳 v0.19.1 via ❄️  impure (shell) ❯ elm install BrianHicks/elm-csv
-- PROBLEM LOADING PACKAGE LIST ------------------------------------------------

I need the list of published packages to figure out how to install things, so I
tried to fetch:

    https://package.elm-lang.org/all-packages

But my HTTP library is giving me the following error message:

    InternalException (HandshakeFailed (Error_Protocol "peer does not support Extended Main Secret" HandshakeFailure))

Are you somewhere with a slow internet connection? Or no internet? Does the link
I am trying to fetch work in your browser? Maybe the site is down? Does your
internet connection have a firewall that blocks certain domains? It is usually
something like that!
```

### Additional context

`ping package.elm-lang.org` goes through, as does `curl https://package.elm-lang.org/all-packages`, so it probably is not something like that.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250525.7c43f08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`

### Notify maintainers

@domenkozar @turboMaCk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414208
