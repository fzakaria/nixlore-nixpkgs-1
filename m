From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: fix build with CUDA 12.4
Date: Mon, 27 May 2024 14:12:11 +0000
Message-ID: <314711.rc1616108192@nixpkgs.nixlore.dev>
In-Reply-To: <314711.patch.30aa294e02dc@nixpkgs.nixlore.dev>
References: <314711@nixpkgs.nixlore.dev> <314711.patch.30aa294e02dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314711#discussion_r1616108192
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
> @@ -27,11 +28,10 @@ let
>    # This ensures xgboost gets the correct libstdc++ when
>    # built with cuda support. This may be removed once
>    # #226165 rewrites cudaStdenv
> -  inherit (cudaPackages) backendStdenv;
> -  stdenv = if cudaSupport then backendStdenv else inputs.stdenv;
> +  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;

This is effectively a no-op, just uses a new name instead of hiding the old symbol. I think this generates a bigger diff, but I've no preferences. If you'd like to go with the new name, I'd still hide the old symbol with `stdenv = throw "Use effectiveStdenv <...>"`
