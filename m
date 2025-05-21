From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 21:49:47 +0000
Message-ID: <406740.rc2101226818@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2098957520@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2098957520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101226818
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/static.nix b/pkgs/development/cuda-modules/db/static.nix
> @@ -0,0 +1,83 @@
> [...]
> +        };
> +      };
> +  package = {
> +    # Compensate for missing manifests
> +    pname.tensorrt = 1;
> +    license.tensorrt = lib.licenses.nvidiaProprietary.shortName;
> +  };
> +  trt_base_url = "https://developer.nvidia.com/downloads/compute/machine-learning/tensorrt/{version}/tars/";

I should've added a comment here, this was added last moment-ish, but yes the `url =` definition for tensorrt uses `replaceStrings` for `{version}`... damn I forget if I put that logic into `release_file.nix`, that would be retarded
