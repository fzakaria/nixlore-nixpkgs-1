From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: fix post extract commands and prevent updates
Date: Thu, 24 Apr 2025 22:27:05 +0000
Message-ID: <401415.rc2059325123@nixpkgs.nixlore.dev>
In-Reply-To: <401415.patch.55dfbf42869a@nixpkgs.nixlore.dev>
References: <401415@nixpkgs.nixlore.dev> <401415.patch.55dfbf42869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401415#discussion_r2059325123
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -15,19 +15,27 @@ let
> [...]
> +      # prevent updates
> +      sed -i -E 's/executeDownload\([^)]+\)\{/executeDownload(){return;/g' $out/resources/app/build/main/main-entry-*.mjs
> +    '';
>    };
>  in
> -appimageTools.wrapType2 {
> -  inherit pname version src;
> +appimageTools.wrapAppImage {

Due to this package needing `nix-update`, we won't be able to use `wrapAppImage`
