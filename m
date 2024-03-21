From: "adconner" <adconner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage(math): cannot install optional packages
Date: Thu, 21 Mar 2024 19:16:07 +0000
Message-ID: <283620.c2013400358@nixpkgs.nixlore.dev>
In-Reply-To: <283620@nixpkgs.nixlore.dev>
References: <283620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283620#issuecomment-2013400358
X-GitHub-Login: adconner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares Can I ask for some clarity on how sage automatically picks up optional packages in the environment, and indeed which packages are considered optional for sage to pick up in this way? For instance, I'm interested in using the COIN-OR backend for MixedIntegerLinearProgram (https://doc.sagemath.org/html/en/reference/spkg/cbc.html). I can add CoinMP to the nix environment, but sage still doesn't automatically see this:

$ nix-shell -p CoinMP sage
$ sage
sage: MixedIntegerLinearProgram(solver="Coin")
...
ModuleNotFoundError: No module named 'sage_numerical_backends_coin'
