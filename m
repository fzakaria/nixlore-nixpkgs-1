From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.granian: use jemalloc hook to fix aarch64-linux
Date: Sat, 24 May 2025 22:29:07 +0000
Message-ID: <410611.rc2105987147@nixpkgs.nixlore.dev>
In-Reply-To: <410611.rc2105943991@nixpkgs.nixlore.dev>
References: <410611@nixpkgs.nixlore.dev> <410611.rc2105943991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410611#discussion_r2105987147
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -39,6 +40,16 @@ buildPythonPackage rec {
>      maturinBuildHook
>    ];
>  
> +  buildInputs = [
> +    (rust-jemalloc-sys.overrideAttrs ({ configureFlags, ... }: {
> +      configureFlags = configureFlags ++ [
> +        # otherwise import check fails with:

Actually with "standard" `rust-jemalloc-sys` being injected the `cannot allocate memory in static TLS block` error happens on x64_64 too. That's a separate issue from the original bug that the `rust-jemalloc-sys` addition is fixing.
