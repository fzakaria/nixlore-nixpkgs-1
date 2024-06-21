From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Fri, 21 Jun 2024 09:34:29 +0000
Message-ID: <321030.rc1648690878@nixpkgs.nixlore.dev>
In-Reply-To: <321030.rc1646661233@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.rc1646661233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1648690878
X-GitHub-Login: GaetanLepage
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

This is what I thought, but looking at the [script](https://github.com/mistricky/codesnap.nvim/blob/main/scripts/build_generator.sh) suggests that the destination should always be `generator.so`...
But now that I have a look at it again, it feels like a mistake...
Could you please help us with this @mistricky ?
