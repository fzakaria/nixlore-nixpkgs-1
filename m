From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Wed, 07 Feb 2024 17:33:50 +0000
Message-ID: <286948.rc1481847929@nixpkgs.nixlore.dev>
In-Reply-To: <286948.patch.df84ec390f9c@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.patch.df84ec390f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1481847929
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -195,7 +195,11 @@ let
>      '';
>  
>      bazelRunTarget = "//jaxlib/tools:build_wheel";
> -    runTargetFlags = [ "--output_path=$out" "--cpu=${arch}" ];
> +    runTargetFlags = [
> +      "--output_path=$out"
> +      "--cpu=${arch}"
> +      "--jaxlib_git_hash=${src.outputHash}"

Does this work btw? I don't even think git hashes have been merged to Nix yet?
