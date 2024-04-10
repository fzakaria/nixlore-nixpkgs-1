From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Wed, 10 Apr 2024 17:54:25 +0000
Message-ID: <271534.rc1559860535@nixpkgs.nixlore.dev>
In-Reply-To: <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1559860535
X-GitHub-Login: eclairevoyant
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

Just to confirm, are these being added because of binaries they provide, or are they libraries to link against?
