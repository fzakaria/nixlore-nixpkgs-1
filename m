From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudioWrapper: don't create dangling symlink on darwin
Date: Sun, 16 Mar 2025 22:12:40 +0000
Message-ID: <388779.rc1997746931@nixpkgs.nixlore.dev>
In-Reply-To: <388779.patch.508b581122bb@nixpkgs.nixlore.dev>
References: <388779@nixpkgs.nixlore.dev> <388779.patch.508b581122bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388779#discussion_r1997746931
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
> @@ -54,7 +56,13 @@ runCommand (rstudio.name + "-wrapper")
>          ''
>        else
>          ''
> -          ln -s ${rstudio}/share $out
> +          ${lib.optionalString (!stdenv.hostPlatform.isDarwin) ''

Wouldn't `stdenv.hostPlatform.isLinux` make more sense here?
