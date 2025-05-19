From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: correct requiredSystemFeatures gccarch condition
Date: Mon, 19 May 2025 03:33:04 +0000
Message-ID: <403960.rc2094778787@nixpkgs.nixlore.dev>
In-Reply-To: <403960.rc2094775766@nixpkgs.nixlore.dev>
References: <403960@nixpkgs.nixlore.dev> <403960.rc2094775766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403960#discussion_r2094778787
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -528,11 +528,29 @@ let
> [...]
> +                  )
> +                )
> +              )
> +              {
> +                requiredSystemFeatures = attrs.requiredSystemFeatures or [ ] ++ [
> +                  "gccarch-${stdenv.buildPlatform.gcc.arch}"
> +                ];
> +              }

> Use `hostPlatform` instead of `buildPlatform` please.

That was the wrong condition. See README

> Also, eval says mass rebuild 🙃

I accidentally typed a wrong condition and corrected it. Now there should be no mass rebuild
