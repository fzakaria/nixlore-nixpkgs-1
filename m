From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Thu, 08 Feb 2024 13:46:34 +0000
Message-ID: <286948.rc1483001755@nixpkgs.nixlore.dev>
In-Reply-To: <286948.rc1481847929@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.rc1481847929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1483001755
X-GitHub-Login: samuela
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

iiuc that's not a nix argument. it ends up mapping here:
https://github.com/google/jax/blob/4c505f8bac45517970149b13343988090fdaa920/jaxlib/tools/build_wheel.py#L45-L50

with that in mind we should instead do
```suggestion
      "--jaxlib_git_hash=${src.rev}"
```
