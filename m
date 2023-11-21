From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 08:49:46 +0000
Message-ID: <268746.rc1400219647@nixpkgs.nixlore.dev>
In-Reply-To: <268746.rc1399720262@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.rc1399720262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1400219647
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -25,7 +20,9 @@
>  , magmaRelease
>  , ninja
>  , config
> -, rocmSupport ? config.rocmSupport
> +  # At least one back-end has to be enabled,
> +  # and we can't default to CUDA since it's unfree
> +, rocmSupport ? !cudaSupport

We could do that, or we could keep the existing interface and deprecate it properly in a separate PR. If one attempts to use an invalid combination they stumble on `broken = true`
