From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 08:24:39 +0000
Message-ID: <319325.rc1639465937@nixpkgs.nixlore.dev>
In-Reply-To: <319325.patch.390ca00b5b2d@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.patch.390ca00b5b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1639465937
X-GitHub-Login: mrcjkb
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

question: if multiple packages have the same dependency, would this result in duplicate entries? 
If so, could this be problematic?
