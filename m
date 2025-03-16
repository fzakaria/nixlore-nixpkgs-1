From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Sun, 16 Mar 2025 15:13:42 +0000
Message-ID: <384838.rc1997640788@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1992191419@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1992191419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1997640788
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -57,28 +77,88 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      -name "libtest_ffi${stdenv.hostPlatform.extensions.sharedLibrary}" -o \
> +      -name "libtest_napi${stdenv.hostPlatform.extensions.sharedLibrary}" \
> +      -delete
>    '';
>  
>    postInstall = lib.optionalString canExecute ''
> +    rm $out/bin/denort
> +    rm $out/bin/test_server

Good idea, thank you. Addressed these in my latest change
