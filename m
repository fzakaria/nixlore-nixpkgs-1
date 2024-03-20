From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 11:30:23 +0000
Message-ID: <279952.rc1531922833@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1531922833
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -195,14 +193,21 @@ backendStdenv.mkDerivation (
> [...]
>      # infinite recursion if applied to `cuda_compat` itself (beside the fact
>      # that it doesn't make sense in the first place)
>      ++ lib.optionals (pname != "cuda_compat" && flags.isJetsonBuild) [
>        # autoAddCudaCompatRunpath must appear AFTER autoAddDriverRunpath.
>        # See its documentation in ./setup-hooks/extension.nix.
> -      autoAddCudaCompatRunpath
> +      # NOTE(@connorbaker): Because autoAddCudaCompatRunpath is in nativeBuildInputs, it tries to use toolchains
> +      # from buildPlatform, but that's not what we want. We want to use our host/target toolchains!

Hm I need to think about this
