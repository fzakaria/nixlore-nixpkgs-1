From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Sun, 11 Feb 2024 23:15:19 +0000
Message-ID: <286948.rc1485685728@nixpkgs.nixlore.dev>
In-Reply-To: <286948.rc1485660944@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.rc1485660944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1485685728
X-GitHub-Login: GaetanLepage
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

Not providing it causes an error. This is a mandatory flag.
As for this magical value, we stole it from them: https://github.com/google/jax/blob/9352a00dab3c465a4e2c651cc6a0fa91e50ae7a2/jaxlib/tools/build_wheel_test.py#L31
