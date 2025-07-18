From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Fri, 18 Jul 2025 20:00:45 +0000
Message-ID: <400351.rc2216838358@nixpkgs.nixlore.dev>
In-Reply-To: <400351.rc2216810960@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.rc2216810960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2216838358
X-GitHub-Login: wolfgangwalther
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

It's easy to confirm that it *can't* work. Just grep for `allowVariants`. It's only used in `top-level/config` and the release notes :)
