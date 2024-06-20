From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Thu, 20 Jun 2024 09:36:33 +0000
Message-ID: <321030.rc1647283626@nixpkgs.nixlore.dev>
In-Reply-To: <321030.rc1646661233@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.rc1646661233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1647283626
X-GitHub-Login: eljamm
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

According to the [docs](https://github.com/NixOS/nixpkgs/blob/138408df0468e52bf4abefc20a566f405724565e/doc/stdenv/cross-compilation.chapter.md#platform-parameters-ssec-cross-platform-parameters):

> The "host platform" is the platform on which a package will be run.

So I think you're right, there.

Also, doesn't the library need to be copied to `lua/generator${extension}` instead of `lua/generator.so` ?
