From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge: revert workaround for wine 9.5
Date: Sun, 30 Mar 2025 13:30:22 +0000
Message-ID: <394378.rc2020158125@nixpkgs.nixlore.dev>
In-Reply-To: <394378.patch.ae1bb6e987dd@nixpkgs.nixlore.dev>
References: <394378@nixpkgs.nixlore.dev> <394378.patch.ae1bb6e987dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394378#discussion_r2020158125
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -152,11 +152,10 @@ multiStdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace "$out/bin/yabridge-host-32.exe" \
> -      --replace 'WINELOADER="wine"' 'WINELOADER="${wine}/bin/wine"'
> -
> -    substituteInPlace "$out/bin/yabridge-host.exe" \
> -      --replace 'WINELOADER="wine"' 'WINELOADER="${wine}/bin/wine64"'
> +    for exe in "$out"/bin/*.exe; do
> +      substituteInPlace "$exe" \
> +        --replace 'WINELOADER="wine"' 'WINELOADER="${wine}/bin/wine"'

Could you make it `--replace-fail` now that it is available?
