From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 19:46:27 +0000
Message-ID: <404973.rc2078366756@nixpkgs.nixlore.dev>
In-Reply-To: <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078366756
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda-library-samples/generic.nix b/pkgs/development/cuda-modules/cuda-library-samples/generic.nix
> @@ -125,22 +121,36 @@ in
> [...]
> +            --replace-fail "''${CUSPARSELT_ROOT}/lib64/libcusparseLt.so" "${lib.getLib cusparselt}/lib/libcusparseLt.so" \
> +            --replace-fail "''${CUSPARSELT_ROOT}/lib64/libcusparseLt_static.a" "${lib.getStatic cusparselt}/lib/libcusparseLt_static.a"
> +        '';
> +
> +      installPhase =
> +        prevAttrs.installPhase or ""
> +        + ''
> +          runHook preInstall

Note:

- `preInstall` should probably run before `prevAttrs.installPhase`
- `prevAttrs.installPhase` might already be running the hooks
