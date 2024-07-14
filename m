From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Sun, 14 Jul 2024 12:54:24 +0000
Message-ID: <325540.rc1677129990@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1677129990
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -18,6 +19,9 @@
>    openblas,
>  
>    cublasSupport ? config.cudaSupport,
> +  # You can find a full list here: https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
> +  # For example if you're on an GTX 1080 that means you're using "Pascal" and you need to pass "sm_60"
> +  arches ? cudaPackages.cudaFlags.arches or [ ],

```suggestion
  cudaArches ? cudaPackages.flags.arches,
```

- A more specific name might be preferable if 1) one was to add rocm support, 2) one were to add a package named "arches" (I hope this never happens, that's a bad name)
- The `or [ ]` is unnecessary, at this point we'd be afraid to change the interface of `cudaPackages.flags`

But IMO this is already good to go
