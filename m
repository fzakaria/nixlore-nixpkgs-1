From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basedpyright: 1.23.1 -> 1.26.0; add misilelab to maintainers
Date: Sat, 08 Feb 2025 08:58:39 +0000
Message-ID: <371176.c2644730939@nixpkgs.nixlore.dev>
In-Reply-To: <371176@nixpkgs.nixlore.dev>
References: <371176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371176#issuecomment-2644730939
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ```diff
> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> index 90f1e12568db..17435652148d 100644
> --- a/pkgs/by-name/ba/basedpyright/package.nix
> +++ b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -44,6 +44,8 @@ buildNpmPackage rec {
>    postInstall = ''
>      mv "$out/bin/pyright" "$out/bin/basedpyright"
>      mv "$out/bin/pyright-langserver" "$out/bin/basedpyright-langserver"
> +    # Remove dangling symlinks created during installation (remove -delete to just see the files, or -print '%l\n' to see the target
> +    find -L $out -type l -print -delete
>    '';
> ```

dont do that, better is to build all workspaces https://github.com/NixOS/nixpkgs/pull/380018

I will create PR for this
