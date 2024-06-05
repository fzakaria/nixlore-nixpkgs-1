From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.datasets
Date: Wed, 05 Jun 2024 03:43:27 +0000
Message-ID: <317354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317354
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I'm trying to build pkgs.haskellPackages.datasets but there are failing dependencies. I tried manually adding the offending packages but they are not of the correct version, eg. hspec wants <2.8 but nixpkgs is 2.11.8.

### Build log
```
.dotfiles on  main [!?] took 28s
❯ home-manager switch --flake . --impure
error: builder for '/nix/store/ar094vsjp9a0kahnpnfxqf8dmwxbpplg-streaming-cassava-0.2.0.0.drv' failed wi
       last 10 log lines:
       > configureFlags: --verbose --prefix=/nix/store/y1nvqlh1l6sgksqn4zil0gxc2r55f5zm-streaming-cassav
       > Using Parsec parser
       > Configuring streaming-cassava-0.2.0.0...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > hspec >=2.4 && <2.8,
       > mtl >=2.2.1 && <2.3,
       > streaming-bytestring >=0.2 && <0.3
       >
       For full logs, run 'nix log /nix/store/ar094vsjp9a0kahnpnfxqf8dmwxbpplg-streaming-cassava-0.2.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/vw6578a6f8bfp72zwdbxn387aawy59q4-datasets-0.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zi69kzd7x9gj7dlcbdb63nfzvwxlmzm5-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h6ic0fd6hmk0hav4106a8ixx2lbkby5m-home-manager-generation.drv' failed to build
```
and the log
```
Error: Setup: Encountered missing or private dependencies:
hspec >=2.4 && <2.8,
mtl >=2.2.1 && <2.3,
streaming-bytestring >=0.2 && <0.3
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`
```
I'm using home manager and flakes, if that is relevant.
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317354
