From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Fri, 26 Jul 2024 15:34:41 +0000
Message-ID: <324665.rc1693266170@nixpkgs.nixlore.dev>
In-Reply-To: <324665.rc1692246391@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev> <324665.rc1692246391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#discussion_r1693266170
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -37,6 +38,11 @@ rustPlatform.buildRustPackage rec {
>  
>    disallowedReferences = lib.optional (!canExecuteHost) buildPackages.argc;
>  
> +  env = {
> +    LANG = "en_US.UTF-8";
> +    LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";

I was scratching my head about what do with this one :)

Great work! I've included the suggestion in 4d248dad5e5391126c3730003b469c022e041713.
