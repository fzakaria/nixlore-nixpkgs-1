From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: git -> 21.0.0, init 20.1.0-rc1
Date: Wed, 05 Feb 2025 19:13:31 +0000
Message-ID: <378713.rc1943536665@nixpkgs.nixlore.dev>
In-Reply-To: <378713.patch.06f4e972efa3@nixpkgs.nixlore.dev>
References: <378713@nixpkgs.nixlore.dev> <378713.patch.06f4e972efa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378713#discussion_r1943536665
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -507,9 +517,11 @@ let
> [...]
> -        patches = builtins.filter
> -          # Crude method to drop polly patches if present, they're not needed for tblgen.
> -          (p: (!lib.hasInfix "-polly" p)) tools.libllvm.patches;
> +        patches =
> +          builtins.filter
> +            # Crude method to drop polly patches if present, they're not needed for tblgen.
> +            (p: (!lib.hasInfix "-polly" p))
> +            tools.libllvm.patches;

What changed here? Did it just get reformatted? If so, can that please be a separate commit so this is easier to review?
