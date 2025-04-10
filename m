From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Thu, 10 Apr 2025 12:29:56 +0000
Message-ID: <397290.rc2037233003@nixpkgs.nixlore.dev>
In-Reply-To: <397290.rc2037213035@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev> <397290.rc2037213035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#discussion_r2037233003
X-GitHub-Login: 3pleX-dev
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

yes I just found the maturin package itself. Thank you
