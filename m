From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking Issue: Removing GHC 8.10
Date: Thu, 03 Oct 2024 17:18:17 +0000
Message-ID: <346214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346214
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not yet clear, when we can or want to drop GHC 8.10, but there is the intention to do this if possible and the following things currently depend on GHC 8.10 and thus need to be dealt with first:

- [ ] Last ghc version for which there exists the old ghcjs is 8.10 (maintainer: obsidian systems) https://github.com/NixOS/nixpkgs/pull/422342
- Some elm packages still need 8.10 (maintainer: @turboMaCk )
  - [x] elmi-to-json #415911
  - [x]  elm-instrument https://github.com/NixOS/nixpkgs/pull/413234 
- [x] pakcs (maintainer: @t4ccer)
- [x] yi (no maintainers)
- [x] ~~hasura-graphql-engine (maintainer: @Lassulus)~~ (broken anyways)

GHC 8.10.7 (binary) is also used for bootstrapping other GHC versions:

- [ ] As boot compiler for GHC 9.0.2 https://github.com/NixOS/nixpkgs/pull/381265
- [x] As boot compiler for GHC 9.2.* (could be replaced by GHC 9.0.2)
- [x] As boot compiler for GHC 9.4.* (could be replaced by GHC 9.0.2, but *not* 9.2.*) #411397

That GHC 9.4 depends on 8.10.7 for bootstrapping is troublesome because:

- [ ] It is the latest GHC to support TemplateHaskell in `pkgsStatic`: https://github.com/NixOS/nixpkgs/issues/367686
- [ ] It is the latest GHC we can cross-compile which is interesting for bootstrapping a native GHC in the future (e.g. on `riscv64-linux`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346214
