From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Wed, 18 Sep 2024 00:02:46 +0000
Message-ID: <339619.rc1764227984@nixpkgs.nixlore.dev>
In-Reply-To: <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1764227984
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -304,192 +308,196 @@ effectiveStdenv.mkDerivation {
> [...]
>            (enableCuda && effectiveStdenv.cc.isClang)
>        )
>      ))
> -  ] ++ lib.optionals enableCuda [
> -    "-DCUDA_FAST_MATH=ON"
> -    "-DCUDA_NVCC_FLAGS=--expt-relaxed-constexpr"
> +  ] ++ optionals enableCuda [
> +    (cmakeBool "CUDA_FAST_MATH" true)

Side-note: this looks suspicious, if it's anything like the respective cpu flag we maybe want to keep away
