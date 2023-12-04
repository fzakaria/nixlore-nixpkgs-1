From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: enable cuDNN only if it is available
Date: Mon, 04 Dec 2023 18:36:21 +0000
Message-ID: <272084.rc1414330622@nixpkgs.nixlore.dev>
In-Reply-To: <272084.patch.d23df73a07a8@nixpkgs.nixlore.dev>
References: <272084@nixpkgs.nixlore.dev> <272084.patch.d23df73a07a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272084#discussion_r1414330622
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20931,7 +20931,8 @@ with pkgs;
>    ctranslate2 = callPackage ../development/libraries/ctranslate2 rec {
>      stdenv = if withCUDA then gcc11Stdenv else pkgs.stdenv;
>      withCUDA = pkgs.config.cudaSupport;
> -    withCuDNN = pkgs.config.cudaSupport;
> +    withCuDNN = withCUDA && (cudaPackages ? cudnn);

The definition is going to need a `meta.broken = !(withCuda -> cudaPackages ? cudnn)`
