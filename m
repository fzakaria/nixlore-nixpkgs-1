From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Mon, 17 Nov 2025 04:19:16 +0000
Message-ID: <411771.rc2532646927@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2532646927
X-GitHub-Login: h7x4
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

I'm a bit confused by this. The openssh test doesn't set `services.perses.enable = true`, so this seems like it wouldn't have any effect?

Maybe adding the new test instead would be better?

```suggestion
    tests.nixos = nixosTests.perses;

```
