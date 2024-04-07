From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Sun, 07 Apr 2024 16:21:08 +0000
Message-ID: <301416.rc1555005179@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1552468808@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1552468808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1555005179
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -137,44 +149,43 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
> +        [[ -d "$path" ]] || continue
> +        mkdir -p share/pkgconfig
> +        mv "$path"/* share/pkgconfig/
> +        rmdir "$path"
> +      done
> +    ''
> +    # Fix the location expected by the pkg-config wrapper.
> +    # TODO(@connorbaker): Not all packages have a lib or dev output, so we should check for their existence.

Good fix; will be included in latest. Thanks as well for the clarification on the behavior of the `output*` family of variables when the output doesn't exist!
