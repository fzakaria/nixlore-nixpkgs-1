From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 15:13:35 +0000
Message-ID: <304942.rc1570952709@nixpkgs.nixlore.dev>
In-Reply-To: <304942.rc1569915517@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.rc1569915517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1570952709
X-GitHub-Login: RossComputerGuy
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

> Popularity does not make a good argument here, or else things like treewide banishing unquoted URLs from the codebase would never happen.

I am aware, however I believe the change should be made with a purpose.

> Although being spread over the whole Nixpkgs codebase, rec is an anti-pattern:
>
> https://nix.dev/guides/best-practices#recursive-attribute-set-rec
>
> Then, `finalAttrs` design pattern (a.k.a. overlay style overridable recursive attributes) was merged more than 3 years ago, to overcome some of the problems of `rec`.

Is there an RFC or issue about treewide removal of `rec`? The way it is upstream works fine currently. That nix.dev page recommends using `let...in` as an option.
