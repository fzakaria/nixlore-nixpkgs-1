From: "Burtannia" <Burtannia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: semaphore-compat-1.0.0
Date: Mon, 10 Feb 2025 04:48:47 +0000
Message-ID: <380815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380815
X-GitHub-Login: Burtannia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Revision (nixos-unstable): `a79cfe0ebd24952b580b1cf08cd906354996d547`.
GHC: 9.4.8

Create a new project with hix:
```
mdkir my-project && cd my-project
nix run 'https://flakehub.com/f/tek/hix/~0.7.tar.gz#new' -- --name 'my-project' --author 'Your Name'
```
By default hix uses the same nixpkgs for your app as it uses for its internals. Update this to the most recent by adding the following to `flake.nix`:
```
inputs.ghc_nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

outputs = { hix, ghc_nixpkgs, ... }: hix {
    envs.dev.ghc.nixpkgs = ghc_nixpkgs;
};
```
Run `nix develop` and kaboom!

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288114330

### Relevant log output
```console
Configuring semaphore-compat-1.0.0...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
unix >=2.8.1.0 && <2.9
```
### Additional context

Technically a duplicate of https://github.com/NixOS/nixpkgs/issues/358179 but that issue doesn't seem to mention that it's also failing on Hydra. The issue has also sat dormant for months with no response so probably worth mentioning it again.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.11`
- nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380815
