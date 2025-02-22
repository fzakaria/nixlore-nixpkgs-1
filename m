From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 22 Feb 2025 19:37:45 +0000
Message-ID: <378705.rc1966587810@nixpkgs.nixlore.dev>
In-Reply-To: <378705.rc1957421339@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.rc1957421339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1966587810
X-GitHub-Login: m1cr0man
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

I wouldn't really call them established patterns. Both of them do pretty weird stuff wrt setting up a custom test derivation builder. I just wanted to place a bunch of independent tests under a subdirectory. I will ask in the contributors matrix chat for a general review of this.
