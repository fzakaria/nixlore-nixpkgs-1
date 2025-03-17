From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudioWrapper: don't create dangling symlink on darwin
Date: Mon, 17 Mar 2025 08:31:34 +0000
Message-ID: <388779.rc1998189494@nixpkgs.nixlore.dev>
In-Reply-To: <388779.rc1998129430@nixpkgs.nixlore.dev>
References: <388779@nixpkgs.nixlore.dev> <388779.rc1998129430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388779#discussion_r1998189494
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
> @@ -54,7 +56,13 @@ runCommand (rstudio.name + "-wrapper")
> [...]
>        else
>          ''
> -          ln -s ${rstudio}/share $out
> +          ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +            # symlink files from unwrapped rstudio so that the desktop file and the icons
> +            # are also installed when using the wrapped version
> +            # TODO: figure out how to handle darwin .app structures
> +            ln -s ${rstudio}/share $out

Even if we copied instead of symlinked, it would have to be `cp -r`, as IIRC `install` can't properly copy recursively...
Also, this was here before this PR, so why change it now?
