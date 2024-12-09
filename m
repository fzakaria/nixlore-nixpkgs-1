From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Mon, 09 Dec 2024 02:22:41 +0000
Message-ID: <363439.rc1875189092@nixpkgs.nixlore.dev>
In-Reply-To: <363439.patch.a5d767c91d7b@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev> <363439.patch.a5d767c91d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#discussion_r1875189092
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -56,5 +56,9 @@ mkWrapper "sdk" (buildEnv {
>      );
>    };
>  
> -  inherit (cli) meta;
> +  meta = {
> +    description = "${cli.meta.description} (combined)";
> +    maintainers = with lib.maintainers; [ corngood ];

Maintainers here should be inherited or a combination of all maintainers from all combined packages imo
