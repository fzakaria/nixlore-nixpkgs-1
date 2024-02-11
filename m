From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Sun, 11 Feb 2024 20:40:54 +0000
Message-ID: <286948.rc1485660944@nixpkgs.nixlore.dev>
In-Reply-To: <286948.patch.df84ec390f9c@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.patch.df84ec390f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1485660944
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -195,7 +195,12 @@ let
> [...]
>  
>      bazelRunTarget = "//jaxlib/tools:build_wheel";
> -    runTargetFlags = [ "--output_path=$out" "--cpu=${arch}" ];
> +    runTargetFlags = [
> +      "--output_path=$out"
> +      "--cpu=${arch}"
> +      # This has no impact whatsoever...
> +      "--jaxlib_git_hash='12345678'"

can we just skip it then? i'd prefer to not insert magical numbers if we can avoid

or why not use `src.rev`?
