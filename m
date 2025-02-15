From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Sat, 15 Feb 2025 12:21:33 +0000
Message-ID: <382282.c2660896680@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2660896680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost no change at this stage, yet:

> Package: added 1, removed 0, changed 1863, Rebuild: linux 1862, darwin 1682

I looked at the rebuilds a bit:
- ~ 700 are from postgresql + extensions directly. That's the minimum any update to all major versions will always have.
- A lot are python packages, which probably depend on psycopg2. psycopg2 needs to use both `libpq` and `postgresqlForTests`. Tested locally, works.
- `haskellPackages` are not using `libpq`, yet. This needs a change to `cabal2nix`, I think.

The changes required for this will need to be made through staging, so I don't think we can bring down the rebuilds in this PR already.
