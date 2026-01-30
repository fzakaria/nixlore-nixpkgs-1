From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Fri, 30 Jan 2026 15:14:45 +0000
Message-ID: <411771.rc2746752751@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2532646927@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2532646927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2746752751
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perses/package.nix b/pkgs/by-name/pe/perses/package.nix
> @@ -118,6 +119,12 @@ buildGoModule (finalAttrs: {
> [...]
>      updateScript = ./update.sh;
>  
> +    tests.nixos = nixosTests.openssh.extendNixOS {
> +      module = {
> +        services.perses.package = finalAttrs.finalPackage;
> +      };
> +    };
> +

Right. Fixed.
