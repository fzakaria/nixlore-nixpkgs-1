From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna 2.2.6 + fix hevm on ghc98
Date: Sat, 25 Jan 2025 11:30:58 +0000
Message-ID: <376526.rc1929526670@nixpkgs.nixlore.dev>
In-Reply-To: <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
References: <376526@nixpkgs.nixlore.dev> <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376526#discussion_r1929526670
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    hashable
> +    optparse-applicative
> +    time
> +    with-utf8
> +  ];
> +
> +  # Note: there is also a runtime dependency of slither-analyzer. So, let's include it.
> +  executableSystemDepends = [ slither-analyzer ];

I don't think this does what you want it to. This is for (non-Haskell) shared libraries the package needs to link against. This does not make anything available at runtime (in PATH). For that, you need to use [`makeWrapper`](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper).
