From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sat, 08 Jun 2024 19:48:02 +0000
Message-ID: <317900.rc1632098383@nixpkgs.nixlore.dev>
In-Reply-To: <317900.rc1632094177@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev> <317900.rc1632094177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#discussion_r1632098383
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -50,27 +59,39 @@ stdenv.mkDerivation rec {
> [...]
> -    # https://github.com/JuliaCI/julia-buildbot/blob/master/master/inventory.py
> -    "JULIA_CPU_TARGET=generic;sandybridge,-xsaveopt,clone_all;haswell,-rdrnd,base(1)"
> +    # https://github.com/JuliaCI/julia-buildkite/blob/main/utilities/build_envs.sh
> +    "JULIA_CPU_TARGET=generic;sandybridge,-xsaveopt,clone_all;haswell,-rdrnd,base(1);x64-64-v4,-rdrnd,base(1)"
>    ] ++ lib.optionals stdenv.isAarch64 [
> -    "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;armv8.2-a,crypto,fullfp16,lse,rdm"
> +    "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
>    ];

Done: https://github.com/NixOS/nixpkgs/pull/318350
