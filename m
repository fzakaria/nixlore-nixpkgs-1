From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: deprecate texlive.combine and other improvements for 24.11
Date: Sun, 07 Apr 2024 13:10:39 +0000
Message-ID: <302339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302339
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successor of #250243. Now that `texlive.withPackages` has been tested for a while, I'd like to make a further round of improvements to `texlive`, and deprecate `texlive.combine`.

The plan:
- `texlive.withPackages` improvements
  - [x] replace `buildEnv` with `mkDerivation (finalAttrs: { ... })`: adding docs becomes `texliveSmall.overrideAttrs { withDocs = true; }`, other customisations become possible via `preConfigure` etc. hooks (#312945)
  - [ ] deprecate `texlive.combine`, temporary `texliveSmall.__overrideTeXConfig`
  - [x] build formats in their own derivations (#291396)
- `buildTeXLivePackage` improvements
  - [ ] build TeX Live packages with `mkDerivation (finalAttrs: { ... })` too, so that overriding can be done via `.overrideAttrs` (requires fine tuning `tlpdb.nix` before stabilising)
  - [x] export top level `texlivePackages` so that all containers are built by Hydra, including docs, and packages appear in search (#289854)
  - [ ] add tlcontrib (#300695)
  - [ ] ...add setup hooks, so that packages can be added as build inputs without the overhead of `withPackages` (sketched in #251434, but takes finessing around using package sets consistently)

Then right after 24.05, I'll start working on a better way of building the binaries in order to make overrides easy (mostly, make switching between TL 2023 and 2024 easy).

### Notify maintainers

@veprbl

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302339
