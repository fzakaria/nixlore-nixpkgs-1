From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: add versionCheckHook and updateScript
Date: Sat, 08 Feb 2025 09:56:07 +0000
Message-ID: <380243.rc1947554542@nixpkgs.nixlore.dev>
In-Reply-To: <380243.rc1947387776@nixpkgs.nixlore.dev>
References: <380243@nixpkgs.nixlore.dev> <380243.rc1947387776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380243#discussion_r1947554542
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
> @@ -32,12 +34,23 @@ buildNpmPackage rec {
>      ln -s $out/lib/node_modules/neovim/node_modules/.bin/neovim-node-host $out/bin/neovim-node-host
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/neovim-node-host";

Just not familiar with it and didn't see it defined anywhere in the file, though my have missed it on mobile. Wasn't sure if it was an actual placeholder for something mean to change. If it's as intended no worries.
