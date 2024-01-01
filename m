From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galleta: init at 20040505_1
Date: Mon, 01 Jan 2024 22:03:07 +0000
Message-ID: <278094.rc1439090259@nixpkgs.nixlore.dev>
In-Reply-To: <278094.rc1439079797@nixpkgs.nixlore.dev>
References: <278094@nixpkgs.nixlore.dev> <278094.rc1439079797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278094#discussion_r1439090259
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galleta/package.nix b/pkgs/by-name/ga/galleta/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "galleta";
> +  version = "20040505_1";
> +
> +  src = fetchzip {
> +      url = "http://sourceforge.net/projects/fast/files/Galleta/Galleta%20v${finalAttrs.version}/galleta_${finalAttrs.version}.zip";
> +      hash = "sha256-tc5XLToyQZutb51ZoBlGWXDpsSqdJ89bjzJwY8kRncA=";

@SuperSandro2000 I tested this change but when I build the package, I get 404 and it cannot download the source.

UP: fixed by `url = "mirror://sourceforge/project/odessa/Galleta/${finalAttrs.version}/galleta_${finalAttrs.version}.zip";`
