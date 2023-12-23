From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Sat, 23 Dec 2023 04:23:17 +0000
Message-ID: <275614.c1868199967@nixpkgs.nixlore.dev>
In-Reply-To: <275614@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#issuecomment-1868199967
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One issue that confused/surprised me is that the default `hasql-pool` package is the 0.9 version, while the newer 0.10 version that is on Hackage is `hasql-pool_0_10`. Does the stackage override take precedence?

Yes, the haskellPackages set in nixpkgs is derived primarily from stackage. In PR #272097, the stackage version is updated to [LTS 21.23](https://www.stackage.org/lts-21.23). For reasons of compatibility with other packages and/or ghc-9.4, the Stackage version of hasql-pool is kept down at [0.9.0.1](https://www.stackage.org/lts-21.23/package/hasql-pool-0.9.0.1). The latest Hackage release of hasql-pool is also available to nixpkgs, for cases like postgrest. See [this note in `main.yml`](https://github.com/NixOS/nixpkgs/blob/f1536eedd821aa210df5577eda124603cc87c5b0/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml#L15-L21).
