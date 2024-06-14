From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 12:46:08 +0000
Message-ID: <319325.rc1639769966@nixpkgs.nixlore.dev>
In-Reply-To: <319325.rc1639465937@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.rc1639465937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1639769966
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -229,12 +229,36 @@ let
> [...]
> +    rawPackDir = vimUtils.packDir packages;
> +
> +  in
> +    rawPackDir.override ({
> +    postBuild = ''
> +      mkdir $out/nix-support
> +      for i in $(find -L $out -name propagated-build-inputs ); do
> +        cat "$i" >> $out/nix-support/propagated-build-inputs

this would result in duplicate entries. I think lua will load the first plugin on the LUA_PATH. 
Until we have lua lockfiles, if you have several different lua dependencies, I guess you are actively screwing up since in nixpkgs we only keep one version of each lua plugin.
