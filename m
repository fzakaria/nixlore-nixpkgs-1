From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] u-config: wrap with pkg-config-wrapper and update to 0.33.3
Date: Wed, 12 Mar 2025 21:54:22 +0000
Message-ID: <357648.rc1992351511@nixpkgs.nixlore.dev>
In-Reply-To: <357648.rc1992332761@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev> <357648.rc1992332761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648#discussion_r1992351511
X-GitHub-Login: marcin-serwin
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

See the description of commit 6cf65d4fd20e9cf6830dedef95d3be37f3d420e0, also see [the comment at the beginning of the Makefile](https://github.com/skeeto/u-config/blob/master/Makefile#L1) that was added recently.
