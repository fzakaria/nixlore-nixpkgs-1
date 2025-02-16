From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sun, 16 Feb 2025 21:44:06 +0000
Message-ID: <378705.rc1957421339@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957421339
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -105,7 +105,7 @@ in {
>  
>    _3proxy = runTest ./3proxy.nix;
>    aaaaxy = runTest ./aaaaxy.nix;
> -  acme = runTest ./acme.nix;
> +  acme = import ./acme/default.nix { inherit runTest; };

I'm not very familiar with how this is structured, but it looks like there's already established patterns for nesting tests, see `installed-tests` and `incus{,-lts}` for instance. Can we follow that?
