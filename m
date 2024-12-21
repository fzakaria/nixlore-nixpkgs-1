From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.tblgen: Fix 12/13/14 build
Date: Sat, 21 Dec 2024 23:01:57 +0000
Message-ID: <366355.rc1894700048@nixpkgs.nixlore.dev>
In-Reply-To: <366355.rc1894696003@nixpkgs.nixlore.dev>
References: <366355@nixpkgs.nixlore.dev> <366355.rc1894696003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366355#discussion_r1894700048
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -60,6 +61,17 @@ let
>      src = src';
>      sourceRoot = "${src.name}/llvm";
>  
> +    postPatch = ''
> +      (
> +        cd ../clang
> +        chmod u+rwX -R .
> +        for p in ${toString clangPatches}

Thanks for the review -- any suggestion of how to express this differently? I'm also highly aware of shell expansion, but my belief (correct me if I'm wrong please) is that these paths should not have spaces in them.  If they can have spaces then it's worth knowing, even if there isn't an obvious better thing to write in this context.
