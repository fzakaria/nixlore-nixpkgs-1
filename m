From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] easyeffects: 7.1.6 -> 7.1.7; adopt; refactor
Date: Tue, 09 Jul 2024 19:47:11 +0000
Message-ID: <322534.rc1671111283@nixpkgs.nixlore.dev>
In-Reply-To: <322534.rc1670148156@nixpkgs.nixlore.dev>
References: <322534@nixpkgs.nixlore.dev> <322534.rc1670148156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322534#discussion_r1671111283
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
> @@ -1,53 +1,59 @@
> [...]
> +  zita-convolver,
>  }:
> +let
> +  # Fix crashes with speexdsp effects
> +  speexdsp' = speexdsp.override { withFftw3 = false; };
> +in
>  
>  stdenv.mkDerivation rec {

this is again, a cosmetic change. given how simple (and few) attributes are at the top-level, this will be a non-issue

discussion about this would also probably be left in https://github.com/NixOS/nixpkgs/issues/315337. until there some real community consensus, nitpicks like this feel a bit silly 🫠
