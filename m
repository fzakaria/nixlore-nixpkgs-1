From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Fri, 19 Jul 2024 10:09:41 +0000
Message-ID: <327444.rc1684162060@nixpkgs.nixlore.dev>
In-Reply-To: <327444.patch.a52c6d92e10f@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.patch.a52c6d92e10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1684162060
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -105,5 +105,7 @@ buildPythonPackage rec {
>        "x86_64-darwin"
>      ];
>      maintainers = [ maintainers.sheepforce ];
> +    # Tests fail
> +    broken = true;

The PySCF tests are notoriously flaky and most of the time off with some minor numerical deviations, where the test assumes tighter convergence of wave functions than reasonable. I will test which of them fail and would prefer If we could blacklist those, instead of breaking this entire very useful package.
