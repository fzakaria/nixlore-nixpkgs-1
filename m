From: "SMFloris" <SMFloris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Sat, 13 Apr 2024 04:44:19 +0000
Message-ID: <271534.rc1563689825@nixpkgs.nixlore.dev>
In-Reply-To: <271534.rc1559860535@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.rc1559860535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1563689825
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -3,24 +3,33 @@
> [...]
>    buildInputs = [
>      llvmPackages.llvm
>      llvmPackages.lld
> +    curl
> +    libxml2
> +    libffi
> +  ] ++ lib.optionals llvmPackages.stdenv.isDarwin [
> +    xar

What a great question and the answer took me on quite a ride and in turn made me modify allot of this PR.

Before this comment, I had the build statically linked (i.e. in a single c3c binary, so it didn't make sense to have the libs in buildInputs). Now I made it so it is dynamically linked, which in turn makes it so that we don't have to pass anymore flags to cmake and it also now makes sense to have these in buildInputs.
