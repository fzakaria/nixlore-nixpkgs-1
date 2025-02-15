From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Sat, 15 Feb 2025 19:03:46 +0000
Message-ID: <382369.rc1957175366@nixpkgs.nixlore.dev>
In-Reply-To: <382369.patch.9837de0da788@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev> <382369.patch.9837de0da788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369#discussion_r1957175366
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elm-land/package.nix b/pkgs/by-name/el/elm-land/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    (elmPackages.fetchElmDeps {
> +      elmPackages = import ./elm-srcs.nix;
> +      elmVersion = elmPackages.elm.version;
> +      registryDat = ./registry.dat;
> +    })
> +    + ''
> +      # Use elm from nixpkgs
> +      ln -sf ${lib.getExe elmPackages.elm} node_modules/.bin/elm

Right this is exactly what I meant in https://github.com/NixOS/nixpkgs/pull/382339#issuecomment-2661018936 :+1:
