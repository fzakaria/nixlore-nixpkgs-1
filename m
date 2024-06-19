From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Wed, 19 Jun 2024 20:29:00 +0000
Message-ID: <321030.rc1646661233@nixpkgs.nixlore.dev>
In-Reply-To: <321030.patch.ebfd3da415ae@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.patch.ebfd3da415ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1646661233
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -400,6 +403,50 @@
> [...]
> +    in
> +    buildVimPlugin {
> +      pname = "codesnap.nvim";
> +      inherit version src;
> +
> +      # https://github.com/mistricky/codesnap.nvim/blob/main/scripts/build_generator.sh
> +      postInstall = let
> +        extension = if stdenv.isDarwin then "dylib" else "so";

you can use sthg like `stdenv.hostPlatform.extensions.sharedLibrary` instead. in this case I guess it should be `targetPlatform` ? I dont know ^^' but I think hostPlatform is for the builder.
