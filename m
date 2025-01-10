From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpwm: 22.11 -> 24.11 + moved outside lisp-modules
Date: Fri, 10 Jan 2025 03:49:48 +0000
Message-ID: <372466.rc1909774351@nixpkgs.nixlore.dev>
In-Reply-To: <372466.rc1909435809@nixpkgs.nixlore.dev>
References: <372466@nixpkgs.nixlore.dev> <372466.rc1909435809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372466#discussion_r1909774351
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -190,45 +190,9 @@ let
> [...]
> -      mkdir -p $out/bin
> -      cp -v stumpwm $out/bin
> -    '';
> -  });
> -
> -  stumpwm-unwrapped = super.stumpwm;
> +  stumpwm = super.stumpwm.overrideAttrs {
> +    inherit (pkgs.stumpwm) src;

Right - We should  inherit `version`, too.
