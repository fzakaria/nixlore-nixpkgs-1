From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secp256k1: 0.5.1 -> 0.6.0
Date: Mon, 09 Dec 2024 11:48:02 +0000
Message-ID: <354528.c2527698841@nixpkgs.nixlore.dev>
In-Reply-To: <354528@nixpkgs.nixlore.dev>
References: <354528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354528#issuecomment-2527698841
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [ ] ~~executables tested on ARCHITECTURE~~ (*none*)
- [x] all depending packages build (*see below*)
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~ (*none*)
- [ ] ~~patches that are remotely available are fetched rather than vendored~~ (*none*)

##### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
###### `x86_64-linux`

  :x: 5 packages failed to build:

- electron-cash
- electron-cash.dist
- electrum-ltc
- electrum-ltc.dist
- glow-lang

  :white_check_mark: 66 packages built:

- echidna
- electrum
- electrum-grs
- electrum-grs.dist
- electrum.dist
- emiluaPlugins.secp256k1
- jami
- ocamlPackages.secp256k1
- opshin
- opshin.dist
- python311Packages.bip-utils
- python311Packages.bip-utils.dist
- python311Packages.bip32
- python311Packages.bip32.dist
- python311Packages.coincurve
- python311Packages.coincurve.dist
- python311Packages.eth-account
- python311Packages.eth-account.dist
- python311Packages.eth-keyfile
- python311Packages.eth-keyfile.dist
- python311Packages.eth-keys
- python311Packages.eth-keys.dist
- python311Packages.ledger-bitcoin
- python311Packages.ledger-bitcoin.dist
- python311Packages.pluthon
- python311Packages.pluthon.dist
- python311Packages.python-secp256k1-cardano
- python311Packages.python-secp256k1-cardano.dist
- python311Packages.secp256k1
- python311Packages.secp256k1.dist
- python311Packages.slither-analyzer
- python311Packages.slither-analyzer.dist
- python311Packages.uplc
- python311Packages.uplc.dist
- python311Packages.web3
- python311Packages.web3.dist
- python312Packages.bip-utils
- python312Packages.bip-utils.dist
- python312Packages.bip32
- python312Packages.bip32.dist
- python312Packages.coincurve
- python312Packages.coincurve.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.ledger-bitcoin
- python312Packages.ledger-bitcoin.dist
- python312Packages.pluthon
- python312Packages.pluthon.dist
- python312Packages.python-secp256k1-cardano
- python312Packages.python-secp256k1-cardano.dist
- python312Packages.secp256k1
- python312Packages.secp256k1.dist
- slither-analyzer (python312Packages.slither-analyzer)
- slither-analyzer.dist (python312Packages.slither-analyzer.dist)
- python312Packages.uplc
- python312Packages.uplc.dist
- python312Packages.web3
- python312Packages.web3.dist
- secp256k1
- ton
- ton.dev
- zeronet-conservancy

##### Comments

Everything tested after cherry-picking both commits onto [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/d0797a04b81caeae77bcff10a9dde78bc17f5661).

All "packages failed to build" already failed before:

* [electron-cash, electron-cash.dist](https://hydra.nixos.org/build/281468957)
* [electrum-ltc, electrum-ltc.dist](https://hydra.nixos.org/build/281467757)
* [glow-lang](https://hydra.nixos.org/build/280733466)

In particular, `python312Packages.web3` no longer fails.

Also superficially tested `electrum` to look at some transactions, and it seems to work without problems.

Thanks for the fixup, @wegank.  This looks fine, I approve, should be merged!
