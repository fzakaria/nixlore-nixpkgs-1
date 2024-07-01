From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Mon, 01 Jul 2024 23:04:19 +0000
Message-ID: <323056.rc1661619218@nixpkgs.nixlore.dev>
In-Reply-To: <323056.patch.82018339bd1a@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.patch.82018339bd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661619218
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -90,16 +90,16 @@ filterAndCreateOverrides {
> [...]
> -          !(cudaAtLeast "12.0" -> (libnvjitlink != null && libnvjitlink.lib != null));
> +          !(cudaAtLeast "12.0" -> (libnvjitlink != null && libnvjitlink != null));
>        };
>      };
>  
>    # TODO(@connorbaker): cuda_cudart.dev depends on crt/host_config.h, which is from
> -  # cuda_nvcc.dev. It would be nice to be able to encode that.
> +  # (getDev cuda_nvcc. It would be nice to be able to encode that.

```suggestion
  # (getDev cuda_nvcc). It would be nice to be able to encode that.
```
