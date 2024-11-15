From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosubst2: init at 0-unstable-2022-07-04
Date: Fri, 15 Nov 2024 02:00:30 +0000
Message-ID: <355211.rc1843096262@nixpkgs.nixlore.dev>
In-Reply-To: <355211.rc1841919482@nixpkgs.nixlore.dev>
References: <355211@nixpkgs.nixlore.dev> <355211.rc1841919482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355211#discussion_r1843096262
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosubst2/package.nix b/pkgs/by-name/au/autosubst2/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    directory
> +  ];
> +  testHaskellDepends = with haskellPackages; [
> +    base
> +    QuickCheck
> +    containers
> +  ];
> +  doCheck = false;

That is because the upstream doesn't have a `Spec.hs` file but it has an useless `as2-test`. I think `haskellPackages.mkDerivation` uses it anyway if it is declared.

https://github.com/uds-psl/autosubst2/blob/8a71e1dc4dea81f13a9572ea302064eb374566c6/as2.cabal#L55
