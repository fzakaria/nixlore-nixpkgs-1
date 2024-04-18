From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 14:58:15 +0000
Message-ID: <304942.rc1570929530@nixpkgs.nixlore.dev>
In-Reply-To: <304942.rc1569915517@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.rc1569915517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1570929530
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednaffe/package.nix b/pkgs/by-name/me/mednaffe/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  gtk3,
> +  mednafen,
> +  pkg-config,
> +  stdenv,
> +  wrapGAppsHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

> Because the majority of other packages use rec

Popularity does not make a good argument here, or else things like treewide banishing unquoted URLs from the codebase would never happen.

> and achieve the same result as what wrapping the attributes in a function does

Although being spread over the whole Nixpkgs codebase, `rec` is an anti-pattern:

https://nix.dev/guides/best-practices#recursive-attribute-set-rec

Then, `finalAttrs` design pattern (a.k.a. _overlay style overridable recursive attributes_) was merged more than 3 years ago, to overcome some of the problems of `rec`.

> Also, what does this change fix or improve that required the removal of rec and wrapping it in a function?

#119942
