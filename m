From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.pkgs: improve symlinks
Date: Sun, 08 Dec 2024 19:54:36 +0000
Message-ID: <321932.rc1875030688@nixpkgs.nixlore.dev>
In-Reply-To: <321932.rc1866848708@nixpkgs.nixlore.dev>
References: <321932@nixpkgs.nixlore.dev> <321932.rc1866848708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321932#discussion_r1875030688
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -235,15 +242,15 @@ let
> [...]
> +        done
> +      else
> +        touch "$out"
> +      fi
>      '';
>  in
> -if outputs == [ ] then removeAttrs fakeTeX [ "outputSpecified" ] else build // outputDrvs
> +mainDrv

It's more like, `texlive.pkgs` should never export `.build` directly. Otherwise any call to `.withPackages` will depend on all tex, texdoc, etc containers of a package, which would blow up the closure size. `.build` is merely a helper exported under `texlivePackages` to enforce that all containers are built and cached.
