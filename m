From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Sun, 24 Nov 2024 14:34:32 +0000
Message-ID: <355122.rc1855464249@nixpkgs.nixlore.dev>
In-Reply-To: <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev> <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#discussion_r1855464249
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -36,17 +53,32 @@ stdenv.mkDerivation rec {
> [...]
> -        --replace "gcc" "$CC" \
> -        --replace "g++" "$CXX"
> -      # fix library_check.sh interpreter error
> -      patchShebangs .
> +        # do not hardcode gcc
> +        substituteInPlace "scripts/bash-autocomplete/extract_switches.sh" \
> +          --replace "gcc" "$CC" \
> +          --replace "g++" "$CXX"

Please, use `--replace-fail` here.
