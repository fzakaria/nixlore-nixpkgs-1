From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Fri, 18 Jul 2025 20:03:30 +0000
Message-ID: <400351.rc2216841962@nixpkgs.nixlore.dev>
In-Reply-To: <400351.rc2216810960@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.rc2216810960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2216841962
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -191,6 +191,16 @@ let
> [...]
> +    inherit
> +      lib
> +      nixpkgsFun
> +      stdenv
> +      overlays
> +      makeMuslParsedPlatform
> +      ;
> +  };

Oh now I see what's going on, after https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2061413592 I didn't add in `lib.optionalAttrs` for the variants attribute in `pkgs/top-level/stage.nix`.
