From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 5.7.0 -> 5.7.1
Date: Tue, 17 Oct 2023 13:07:57 +0000
Message-ID: <261578.rc1362085392@nixpkgs.nixlore.dev>
In-Reply-To: <261578.rc1362051710@nixpkgs.nixlore.dev>
References: <261578@nixpkgs.nixlore.dev> <261578.rc1362051710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261578#discussion_r1362085392
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -123,6 +123,12 @@ let
>        feature = "build packages with CUDA support by default";
>      };
>  
> +    rocmSupport = mkMassRebuild {
> +      type = types.bool;
> +      default = false;
> +      feature = "build packages with ROCm support by default";
> +    };

See #261315
It's something I was needing to do anyway, there will be an upcoming PR actually using it.
To be more concise: It's so we don't need ``-rocm`` ``-cuda`` variants of things cluttering ``all-packages.nix``
