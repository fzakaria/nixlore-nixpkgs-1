From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 23:05:09 +0000
Message-ID: <298388.rc1545508699@nixpkgs.nixlore.dev>
In-Reply-To: <298388.patch.d276a67466c2@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.patch.d276a67466c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1545508699
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rccl/default.nix b/pkgs/development/rocm-modules/6/rccl/default.nix
> @@ -65,7 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Really strange behavior, `#!/usr/bin/env perl` should work...
>      substituteInPlace CMakeLists.txt \
> -      --replace "\''$ \''${hipify-perl_executable}" "${perl}/bin/perl ${hipify}/bin/hipify-perl"
> +      --replace "\''$ \''${hipify-perl_executable}" "${perl}/bin/perl ${hipify}/bin/hipify-perl" \
> +      --replace-warn "-parallel-jobs=12" "-parallel-jobs=1" \
> +      --replace-warn "-parallel-jobs=16" "-parallel-jobs=1"

What is the reason for those changes?
