From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 2.3.0 -> 2.6.0
Date: Mon, 17 Feb 2025 08:34:11 +0000
Message-ID: <382604.rc1957812228@nixpkgs.nixlore.dev>
In-Reply-To: <382604.rc1957799256@nixpkgs.nixlore.dev>
References: <382604@nixpkgs.nixlore.dev> <382604.rc1957799256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382604#discussion_r1957812228
X-GitHub-Login: xanderio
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

This was bumped in https://github.com/NixOS/nixpkgs/pull/381861, it's just currently not in the unstable branch only on master.
