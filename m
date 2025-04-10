From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Thu, 10 Apr 2025 12:19:12 +0000
Message-ID: <397290.rc2037213035@nixpkgs.nixlore.dev>
In-Reply-To: <397290.r2756468154@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev> <397290.r2756468154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#discussion_r2037213035
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
> @@ -15,6 +15,15 @@
> [...]
>  
> +# Sorts RECORD file in wheel archives to make them deterministic. See: https://github.com/NixOS/nixpkgs/issues/384708
> +let
> +  patchedMaturinBuildHook = rustPlatform.maturinBuildHook.overrideAttrs (oldAttrs: {
> +    patches = (oldAttrs.patches or [ ]) ++ [
> +      ./wheel-deterministic-record.patch
> +    ];
> +  });

shouldn't this be applied to the `maturin` package itself, rather than to the `maturinBuildHook`?
