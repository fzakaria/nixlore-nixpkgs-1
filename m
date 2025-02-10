From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.10.0 -> 9.20.0
Date: Mon, 10 Feb 2025 22:23:23 +0000
Message-ID: <380585.rc1949982931@nixpkgs.nixlore.dev>
In-Reply-To: <380585.patch.2133ff69f58c@nixpkgs.nixlore.dev>
References: <380585@nixpkgs.nixlore.dev> <380585.patch.2133ff69f58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380585#discussion_r1949982931
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
> @@ -30,11 +30,16 @@ buildNpmPackage' rec {
> [...]
> +  npmDepsHash = "sha256-F3EUANBvniczR7QxNfo1LlksYPxXt16uqJDFzN6u64Y=";
>  
>    dontNpmBuild = true;
>    dontNpmPrune = true;
>  
> +  postFixup = ''
> +    # Remove broken symlink
> +    rm $out/lib/node_modules/eslint/node_modules/eslint-config-eslint

I think we want it to point to the dependency in the packages folder in src 
https://github.com/eslint/eslint/tree/main/packages/eslint-config-eslint

Maybe we should be outputting that somehow? 

I see they have 2 subprojects for `js` and `eslint-config-eslint`
