From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 01:03:57 +0000
Message-ID: <325540.rc1674911625@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674911625
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -28,38 +29,53 @@
>  
>    metalSupport ? stdenv.isDarwin && stdenv.isAarch64,
>  
> +  # You can find a full list here: https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
> +  # For example if you're on an GTX 1080 that means you're using "Pascal" and you need to pass "6.0"
> +  cudaCapabilities ? cudaPackages.cudaFlags.cudaCapabilities or [ ],

`or [ ]` is unnecessary, we guarantee this attribute to exist; that said seems like what you end up using is more like
```suggestion
  cudaCapabilities ? lib.take 1 cudaPackages.flags.realArches,
```
E.g.
```
❯ nix repl -f '<nixpkgs>'
...
nix-repl> lib.take 1 cudaPackages.flags.realArches
[ "sm_60" ]
```
However, are you sure you want to use `sm_` and not `compute_` (which would generate the PTX)?
