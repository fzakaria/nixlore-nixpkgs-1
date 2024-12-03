From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.pkgs: improve symlinks
Date: Tue, 03 Dec 2024 01:22:03 +0000
Message-ID: <321932.rc1866848708@nixpkgs.nixlore.dev>
In-Reply-To: <321932.patch.3345e0222088@nixpkgs.nixlore.dev>
References: <321932@nixpkgs.nixlore.dev> <321932.patch.3345e0222088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321932#discussion_r1866848708
X-GitHub-Login: veprbl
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

Please, help me understand this. Why is it safe to replace `build` with `containers.out`?
