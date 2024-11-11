From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zap-chip: split GUI off into zap-chip-gui
Date: Mon, 11 Nov 2024 14:58:49 +0000
Message-ID: <354249.rc1836810074@nixpkgs.nixlore.dev>
In-Reply-To: <354249.patch.3d28eb3b7bc8@nixpkgs.nixlore.dev>
References: <354249@nixpkgs.nixlore.dev> <354249.patch.3d28eb3b7bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354249#discussion_r1836810074
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
> @@ -50,19 +51,22 @@ buildNpmPackage rec {
> [...]
> +  postInstall =
> +    ''
> +      # this file is also used at runtime
> +      install -m644 .version.json $out/lib/node_modules/zap/
> +    ''
> +    + lib.optionalString (!withGui) ''
> +      # home-assistant chip-* python packages need the executable under the name zap-cli
> +      ln -s $out/bin/zap $out/bin/zap-cli

that would be mv then, as `zap` is the gui
