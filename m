From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: enable NUMA in rts if supported
Date: Tue, 15 Jul 2025 09:16:47 +0000
Message-ID: <425052.rc2206946382@nixpkgs.nixlore.dev>
In-Reply-To: <425052.patch.b7b0d102caff@nixpkgs.nixlore.dev>
References: <425052@nixpkgs.nixlore.dev> <425052.patch.b7b0d102caff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425052#discussion_r2206946382
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -565,8 +574,13 @@ stdenv.mkDerivation (
> [...]
> -    depsTargetTarget = map lib.getDev (libDeps targetPlatform);
> -    depsTargetTargetPropagated = map (lib.getOutput "out") (libDeps targetPlatform);
> +    # stage1 GHC doesn't need to link against libnuma, so it's target specific
> +    depsTargetTarget = map lib.getDev (
> +      libDeps targetPlatform ++ lib.optionals enableNuma [ targetLibs.numactl ]
> +    );
> +    depsTargetTargetPropagated = map (lib.getOutput "out") (
> +      libDeps targetPlatform ++ lib.optionals enableNuma [ targetLibs.numactl ]

Very frustrating that the formatter collapses this even if you put everything on separate lines…
