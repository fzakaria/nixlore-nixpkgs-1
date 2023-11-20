From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 20:33:32 +0000
Message-ID: <268746.rc1399720262@nixpkgs.nixlore.dev>
In-Reply-To: <268746.patch.1e33c8819f40@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.patch.1e33c8819f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1399720262
X-GitHub-Login: samuela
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

This diff strikes me as suspect... IIUC this package builds iff exactly one of (cudaSupport, rocmSupport) is enabled. In the spirit of [making illegal states unrepresentable](https://blog.janestreet.com/effective-ml-revisited/), it seems to me that we should support only a single flag instead of two boolean flags. 

Admittedly, I do not have an obvious choice of name or design for such a flag of the top of my head. Perhaps
```
, backend ? "cuda"
```
where `backend` serves as a sort of enum for the two backend options?
