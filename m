From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Mon, 29 Jul 2024 05:07:31 +0000
Message-ID: <307683.rc1694559753@nixpkgs.nixlore.dev>
In-Reply-To: <307683.rc1694320091@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.rc1694320091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1694559753
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  libX11,
> +  tcsh,
> +  tk,
> +}:
> +let
> +  csh = runCommand "csh" { } ''
> +    mkdir -p $out/bin
> +    cp ${tcsh}/bin/tcsh $out/bin/csh

I'd like to recommend use of `${lib.getExe tcsh}` ~~(or `${lib.getExe' tcsh "csh"}` if the tcsh package does not define `meta.mainProgram`)~~ instead of `${tcsh}/bin/csh`
