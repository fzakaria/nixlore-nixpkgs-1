From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: correct requiredSystemFeatures gccarch condition
Date: Mon, 19 May 2025 03:27:48 +0000
Message-ID: <403960.rc2094775766@nixpkgs.nixlore.dev>
In-Reply-To: <403960.patch.8571cc18d940@nixpkgs.nixlore.dev>
References: <403960@nixpkgs.nixlore.dev> <403960.patch.8571cc18d940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403960#discussion_r2094775766
X-GitHub-Login: RossComputerGuy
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

Use `hostPlatform` instead of `buildPlatform` please. Also, eval says mass rebuild :upside_down_face:
