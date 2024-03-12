From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Tue, 12 Mar 2024 16:13:35 +0000
Message-ID: <286134.rc1521756556@nixpkgs.nixlore.dev>
In-Reply-To: <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1521756556
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -30,21 +27,57 @@ let
> [...]
> +
> +    inherit combinePackages;
> +
> +    ## Files in versions/ are generated automatically by update.sh ##
> +    dotnet_6-bin = makeDotnet (import ./versions/6.0.nix buildAttrs);
> +    dotnet_7-bin = makeDotnet (import ./versions/7.0.nix buildAttrs);
> +    dotnet_8-bin = makeDotnet (import ./versions/8.0.nix buildAttrs);
> +    dotnet_8_0_102-bin = makeDotnet (import ./versions/8.0.102.nix buildAttrs);

maybe name this `dotnet_8_bootstrap` or something similar, so the purpose of the package is obvious (and it doesn't get used when not needed by accident). Or at least add a comment.
