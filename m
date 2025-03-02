From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Abnes-font: init 1.0.0
Date: Sun, 02 Mar 2025 01:25:38 +0000
Message-ID: <386241.rc1976520255@nixpkgs.nixlore.dev>
In-Reply-To: <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev> <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241#discussion_r1976520255
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/abnes-font/default.nix b/pkgs/data/fonts/abnes-font/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Abnes Font made by 177 Studio free only for indivduals";
> +    homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/";
> +    license = lib.licenses.unfreeRedistributable;

I am concerned about the [licensing restrictions](https://177studio.com/license/) of this font. They clearly state the following:

> Of course, this license doesn’t allow re-distribution of the font in any form.

...which would immediately make this `lib.licenses.unfree`. However, I don't see any way to download the font from `177studio.com` without paying for a `Standart License`(sic). This may mean this derivation is fetching from an illegal source, and thus cannot be included in Nixpkgs. Could you please clarify this font's license, and how exactly we would be allowed to package it here?
