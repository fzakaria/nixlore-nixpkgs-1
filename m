From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 5.7.0 -> 5.7.1
Date: Tue, 17 Oct 2023 20:14:57 +0000
Message-ID: <261578.rc1362709704@nixpkgs.nixlore.dev>
In-Reply-To: <261578.rc1362051710@nixpkgs.nixlore.dev>
References: <261578@nixpkgs.nixlore.dev> <261578.rc1362051710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261578#discussion_r1362709704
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

cc @markuskowa since he's the one who suggested ``rocmSupport`` to me.
Any input you have would be helpful here.
Would it be better to have rocmSupport on by default and be turned off when cudaSupport is true?
We can do this because rocm stuff is open source with the exception of hsa-amd-aqlprofile which only one package may or may not actually need.
