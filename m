From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Thu, 13 Nov 2025 14:55:16 +0000
Message-ID: <297590.rc2523788370@nixpkgs.nixlore.dev>
In-Reply-To: <297590.patch.a725317c923e@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev> <297590.patch.a725317c923e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#discussion_r2523788370
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh b/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh
> @@ -1,27 +1,36 @@
> [...]
> +    arrayRef=( "${newArray[@]}" )
>  }
>  
> -postFixupHooks+=("autoFixElfFiles addCudaCompatRunpath")
> +
> +if [[ -n "@libcudaPath@" ]] ; then
> +    arrayInsertBefore elfPrependRunpaths "@driverLink@/lib" "@libcudaPath@"
> +fi

related: https://github.com/NixOS/nixpkgs/pull/385960
