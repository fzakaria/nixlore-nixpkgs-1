From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base16-schemes: modernize, unstable-2025-04-18 -> 0-unstable-2025-06-04
Date: Tue, 10 Jun 2025 22:17:33 +0000
Message-ID: <414822.rc2138854153@nixpkgs.nixlore.dev>
In-Reply-To: <414822.rc2135339704@nixpkgs.nixlore.dev>
References: <414822@nixpkgs.nixlore.dev> <414822.rc2135339704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414822#discussion_r2138854153
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base16-schemes/package.nix b/pkgs/by-name/ba/base16-schemes/package.nix
> @@ -24,10 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "All the color schemes for use in base16 packages";
> -    homepage = finalAttrs.src.meta.homepage;
> -    maintainers = [ maintainers.DamienCassou ];
> -    license = licenses.mit;
> +    homepage = "https://github.com/tinted-theming/schemes";

because if src is overridden to something without a homepage `finalAttrs.src.meta.homepage` will cause an error, similar to https://github.com/NixOS/nixpkgs/issues/367739.
