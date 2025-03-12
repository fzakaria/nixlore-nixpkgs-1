From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] u-config: wrap with pkg-config-wrapper and update to 0.33.3
Date: Wed, 12 Mar 2025 21:39:19 +0000
Message-ID: <357648.rc1992332761@nixpkgs.nixlore.dev>
In-Reply-To: <357648.patch.d734cff4c6d6@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev> <357648.patch.d734cff4c6d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648#discussion_r1992332761
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    foundMakefile=1 # for checkPhase
> +    $CC -Os -o ${finalAttrs.meta.mainProgram} generic_main.c
> +
> +    runHook postBuild
> +  '';

Is there a reason to not use the build Makefile?
