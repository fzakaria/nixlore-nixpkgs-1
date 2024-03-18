From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with` in `pkgs/development/compilers/gcc`
Date: Mon, 18 Mar 2024 22:41:41 +0000
Message-ID: <295975.rc1529393847@nixpkgs.nixlore.dev>
In-Reply-To: <295975.patch.f29b5bc9b530@nixpkgs.nixlore.dev>
References: <295975@nixpkgs.nixlore.dev> <295975.patch.f29b5bc9b530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295975#discussion_r1529393847
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -69,37 +87,9 @@ let
> [...]
> -
> -with lib;
> -with builtins;
> +  is49 = majorVersion == "4" && versions.minor version == "9";
> +  is48 = majorVersion == "4" && versions.minor version == "8";
>  
> -let inherit version;
>      disableBootstrap = atLeast11 && !stdenv.hostPlatform.isDarwin && (atLeast12 -> !profiledCompiler);

Here's the indent bugaboo.
