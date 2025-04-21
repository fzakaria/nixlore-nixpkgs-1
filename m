From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: use finalAttrs and fix version overriding
Date: Mon, 21 Apr 2025 07:57:03 +0000
Message-ID: <400457.rc2052099238@nixpkgs.nixlore.dev>
In-Reply-To: <400457.rc2051950237@nixpkgs.nixlore.dev>
References: <400457@nixpkgs.nixlore.dev> <400457.rc2051950237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400457#discussion_r2052099238
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -184,7 +177,7 @@ goBuild {
>    # replace inaccurate version number with actual release version
>    postPatch = ''
>      substituteInPlace version/version.go \
> -      --replace-fail 0.0.0 '${version}'
> +      --replace-fail 0.0.0 "$version"

> This implies, that the top-level attributes are being passed down as environment variables.

This command is executed in the same Bash shell as other commands in `pkgs/stdenv/generic/setup.sh`. It doesn't have tobe an environment variable to bereferenced here.

Attributes are still passed as shell variables in the `setup.sh`-based build flow when`__structuredAttrs` is true.
