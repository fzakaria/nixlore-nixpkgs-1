From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Tue, 16 Jul 2024 09:03:17 +0000
Message-ID: <327438.rc1679029160@nixpkgs.nixlore.dev>
In-Reply-To: <327438.patch.da423c7975b4@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev> <327438.patch.da423c7975b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#discussion_r1679029160
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -1,136 +1,247 @@
> [...]
> -    ++ lib.optionals cudaSupport [ "--with-cuda=${lib.getDev cudaPackages.cuda_cudart}" "--enable-dlopen" ]
> -    ++ lib.optionals fabricSupport [ "--with-psm2=${lib.getDev libpsm2}" "--with-libfabric=${lib.getDev libfabric}" ]
> -    ;
> +    (lib.withFeatureAs cudaSupport "cuda" (lib.getDev cudaPackages.cuda_cudart))
> +    (lib.enableFeature cudaSupport "dlopen")
> +    (lib.withFeatureAs fabricSupport "psm2" (lib.getDev libpsm2))
> +    (lib.withFeatureAs fabricSupport "ofi" (lib.getDev libfabric))
> +    (lib.withFeatureAs fabricSupport "ofi-libdir" "${lib.getLib libfabric}/lib")

 > configure: error: "yes" or "no" are not valid arguments for --with-ofi-libdir

on aarch64-linux this seems to yield "yes" or "no" !?
