From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: create binary in $out/bin
Date: Sat, 08 Feb 2025 00:32:53 +0000
Message-ID: <380235.rc1947354720@nixpkgs.nixlore.dev>
In-Reply-To: <380235.rc1947339578@nixpkgs.nixlore.dev>
References: <380235@nixpkgs.nixlore.dev> <380235.rc1947339578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380235#discussion_r1947354720
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
> @@ -27,6 +27,11 @@ buildNpmPackage rec {
>      runHook postBuild
>    '';
>  
> +  postInstall = ''
> +    mkdir $out/bin
> +    ln -s $out/lib/node_modules/neovim/node_modules/.bin/neovim-node-host $out/bin/neovim-node-host
> +  '';
> +

Would you mind making a separate PR for that, since it's not really related to this fix?
