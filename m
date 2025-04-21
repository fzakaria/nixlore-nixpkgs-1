From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: enable build of libatomic
Date: Mon, 21 Apr 2025 12:24:30 +0000
Message-ID: <398520.rc2052328963@nixpkgs.nixlore.dev>
In-Reply-To: <398520.rc2051821522@nixpkgs.nixlore.dev>
References: <398520@nixpkgs.nixlore.dev> <398520.rc2051821522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398520#discussion_r2052328963
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -23,6 +23,29 @@
> [...]
>  
> +  # Whether to build the set of __atomic_* routines that would typically
> +  # be provided by libatomic in gcc environments. Although this has
> +  # always been available, we only enable this by default on LLVM >= 13
> +  # since that's when the standalone build became available; GCC's
> +  # libatomic should be used in other cases.
> +  withAtomics ?
> +    (stdenv.hostPlatform.useLLVM or false)

ah, good to know. we do `stdenv.hostPlatform.useLLVM or false` everywhere in this file so I assumed I was missing something
