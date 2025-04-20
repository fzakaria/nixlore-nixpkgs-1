From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: enable build of libatomic
Date: Sun, 20 Apr 2025 22:18:29 +0000
Message-ID: <398520.rc2051821522@nixpkgs.nixlore.dev>
In-Reply-To: <398520.patch.7582576e00e4@nixpkgs.nixlore.dev>
References: <398520@nixpkgs.nixlore.dev> <398520.patch.7582576e00e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398520#discussion_r2051821522
X-GitHub-Login: RossComputerGuy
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

We don't need the `or false` since `lib/systems/default.nix` adds it in.
