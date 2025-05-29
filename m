From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Thu, 29 May 2025 17:04:04 +0000
Message-ID: <394294.rc2114383039@nixpkgs.nixlore.dev>
In-Reply-To: <394294.patch.9dbc689a07a7@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev> <394294.patch.9dbc689a07a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#discussion_r2114383039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -267,10 +316,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ''
> +    + lib.optionalString withAllTargets ''
> +      for target in ${lib.escapeShellArgs allGasTargets}; do
> +        make -C "$NIX_BUILD_TOP/build-$target/gas" -j"$NIX_BUILD_CORES" \
> +          $makeFlags "''${makeFlagsArray[@]}" $installFlags "''${installFlagsArray[@]}" \
> +          install-exec-bindir
> +      done
> +      ln -s $out/bin/${stdenv.targetPlatform.config}-as $out/bin/as

Do we still want to privilege one platform for the all‐targets build?
