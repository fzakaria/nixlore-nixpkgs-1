From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-wrapper: add special case for FreeBSD headers
Date: Wed, 28 May 2025 23:22:29 +0000
Message-ID: <384615.rc2112915031@nixpkgs.nixlore.dev>
In-Reply-To: <384615.rc2112888937@nixpkgs.nixlore.dev>
References: <384615@nixpkgs.nixlore.dev> <384615.rc2112888937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384615#discussion_r2112915031
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -336,12 +336,25 @@ let
> [...]
> +            ''
> +              echo "-idirafter ${lib.getLib cc}/lib/clang/${clangVersion}/include" >> $out/nix-support/cc-cflags
> +            ''
> +          else
> +            ''
> +              ln -s "${lib.getLib cc}/lib/clang/${clangVersion}/include" "$rsrc"
> +            ''
> +        );

I suppose, though I have no stake in it going straight to master and instead opted for it to be maximally clean code.
