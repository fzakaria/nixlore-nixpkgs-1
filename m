From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 2.3.0 -> 2.6.0
Date: Tue, 18 Feb 2025 10:36:20 +0000
Message-ID: <382604.rc1959480977@nixpkgs.nixlore.dev>
In-Reply-To: <382604.rc1957799256@nixpkgs.nixlore.dev>
References: <382604@nixpkgs.nixlore.dev> <382604.rc1957799256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382604#discussion_r1959480977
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

Do to how be build thing in hydra and how channels work this only hit the unstable branch in the last few hours. https://nixpk.gs/pr-tracker.html?pr=381861
