From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hledger-utils
Date: Wed, 15 Nov 2023 20:20:10 +0000
Message-ID: <267682.c1813203449@nixpkgs.nixlore.dev>
In-Reply-To: <267682@nixpkgs.nixlore.dev>
References: <267682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267682#issuecomment-1813203449
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quicker than I thought, sadly, I had to skip several commits due to failing evaluation.

* possible first bad commit: [1008860a08aa835682e86169d995d0e55450b462] haskellPackages.foldable1-classes-compat: Disable tests to break recursion cycle
* possible first bad commit: [28cd493da3a155c59a08717f16c2a9d8e01a2276] haskellPackages: drop more obsolete overrides
* possible first bad commit: [bfe0cb4ebdd87f3995af37344c6dc3e19b474ac6] haskellPackages: drop more obsolete overrides
* possible first bad commit: [29c342186d0852cfeca2f4fa9410f579dbc7ec58] haskellPackages: drop more outdated overrides
* possible first bad commit: [871fdf1dcb5afc41c59f76e8e585d91849053015] haskellPackages: Remove obsolete aeson_2_1_2_1 overrides
* possible first bad commit: [d75e7e5edeeaebb5b1679acd88b5584f232f83ca] Merge master into haskell-updates
* possible first bad commit: [59e94be9fea7441abd0fef034b019e3f392bd89f] ghc: update default version 9.2.x -> 9.4.x
* possible first bad commit: [ff11be7cbff74717137360c919fd0ee8859d56cd] haskellPackages: regenerate package set based on current config

As all of his is haskell related, I have to assume that indeed there is actually a problem in `hledger` now, and that one of this updates changed `hledger`s behaviour somehow, which broke this `hledger-utils` test.
