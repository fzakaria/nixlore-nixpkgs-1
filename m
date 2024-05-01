From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: propagate sdkRoot via extraBuildInputs
Date: Wed, 01 May 2024 22:19:27 +0000
Message-ID: <308366.rc1586882892@nixpkgs.nixlore.dev>
In-Reply-To: <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
References: <308366@nixpkgs.nixlore.dev> <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308366#discussion_r1586882892
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -138,9 +138,8 @@ let
>  
>          inherit config;
>  
> -        extraBuildInputs = [ prevStage.darwin.CF ];
> -        extraNativeBuildInputs = extraNativeBuildInputs
> -          ++ [ prevStage.darwin.apple_sdk.sdkRoot ];
> +        extraBuildInputs = [ prevStage.darwin.CF prevStage.darwin.apple_sdk.sdkRoot ];
> +        extraNativeBuildInputs = extraNativeBuildInputs;

Potentially use inherit?
