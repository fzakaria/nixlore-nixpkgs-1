From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.100 -> 1.11.102
Date: Tue, 10 Jun 2025 16:35:21 +0000
Message-ID: <410555.rc2138340897@nixpkgs.nixlore.dev>
In-Reply-To: <410555.rc2135839802@nixpkgs.nixlore.dev>
References: <410555@nixpkgs.nixlore.dev> <410555.rc2135839802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410555#discussion_r2138340897
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -60,13 +66,21 @@ stdenv.mkDerivation (
>      # this shouldn't be in the closure just for unused scripts.
>      dontPatchShebangs = true;
>  
> +    configurePhase = ''
> +      mkdir -p node_modules/
> +      cp -r $offlineCache/node_modules/* node_modules/
> +      substituteInPlace package.json --replace-fail "tsx " "node node_modules/tsx/dist/cli.mjs "
> +    '';

See https://github.com/NixOS/nixpkgs/pull/415625/files#diff-3c32fe392c80918d2365e0d64e1469ecb8e49e5101382b105153dbd129f7dcbd
