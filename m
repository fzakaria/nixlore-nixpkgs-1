From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 2.3.0 -> 2.6.0
Date: Tue, 18 Feb 2025 11:33:52 +0000
Message-ID: <382604.rc1959563355@nixpkgs.nixlore.dev>
In-Reply-To: <382604.patch.1feaad04030d@nixpkgs.nixlore.dev>
References: <382604@nixpkgs.nixlore.dev> <382604.patch.1feaad04030d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382604#discussion_r1959563355
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -1,25 +1,38 @@
> [...]
>    };
>  
>    frontend = callPackage (import ./mealie-frontend.nix src version) { };
>  
> -  pythonpkgs = python3Packages;
> +  pythonpkgs = python3Packages.override {
> +    overrides = _self: super: {
> +      openai = super.openai.overridePythonAttrs (_old: rec {

You could also just cherry-pick that commit, which is a better solution I believe. But feel free to leave it as is if you deem it better for some reason.
https://github.com/mealie-recipes/mealie/commit/3b12a62fc602abf2c7922bd167c9161af3caa07f
