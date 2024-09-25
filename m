From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 1.46.2 -> 1.46.3
Date: Wed, 25 Sep 2024 15:02:44 +0000
Message-ID: <343868.rc1775413637@nixpkgs.nixlore.dev>
In-Reply-To: <343868.patch.c0be00a71657@nixpkgs.nixlore.dev>
References: <343868@nixpkgs.nixlore.dev> <343868.patch.c0be00a71657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343868#discussion_r1775413637
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -102,6 +105,12 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

Consider adding a comment to give context.
