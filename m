From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Wed, 24 Jul 2024 23:36:15 +0000
Message-ID: <328258.rc1690589463@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1690260219@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1690260219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1690589463
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -34,65 +44,61 @@
>    rocmSupport ? config.rocmSupport,
>    rocmPackages ? { },
>    gpuTargets ? [ ],
> -}:
> +}@args:

We don't `inherit` because we want to choose between `stdenv` and `cudaPackages.backendStdenv`
