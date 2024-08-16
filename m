From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 16 Aug 2024 13:46:00 +0000
Message-ID: <328980.rc1719868552@nixpkgs.nixlore.dev>
In-Reply-To: <328980.patch.3482c1135c52@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.patch.3482c1135c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1719868552
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1803,10 +1803,33 @@ let
> [...]
> +         pkgs.autoAddDriverRunpath
> +       ];
> +      buildInputs = attrs.buildInputs or [ ] ++ [
> +        "${lib.getLib R}/lib/R" # libR
> +        pkgs.zlib
> +      ] ++ lib.optionals pkgs.config.cudaSupport [
> +        pkgs.cudaPackages.cuda_cudart
> +      ];

These changes are sufficient to do something like

```
> library(torch)
> torch_sum(torch_randn(c(10, 10), device="cuda"))
```

However, normally libtorch_cuda links e.g. libcublas, etc, which I didn't have to explicitly mention. I suppose that means they're not listed in DT_NEEDED and are loaded by dlopen instead. Either way I expect all related functionality to be broken and I can't allocate the time to do more tests unfortunately

I also see there's a lot of garbage in the outputs, e.g. a vendored copy of `libcudart.so`. You could link those by telling autoPatchelf to add `$ORIGIN`, but I'd advise against it and recommend that you delete the vendored libraries. Cuda libraries tend to need ad hoc patchelfing as well, we've had issues with that before. Cuda libraries that originate from PyPi are usually broken, which is why we link the ones from `cudaPackages` instead
