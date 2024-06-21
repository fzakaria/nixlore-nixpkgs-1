From: "mistricky" <mistricky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Fri, 21 Jun 2024 12:15:10 +0000
Message-ID: <321030.rc1648883940@nixpkgs.nixlore.dev>
In-Reply-To: <321030.rc1646661233@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.rc1646661233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1648883940
X-GitHub-Login: mistricky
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

Hi @GaetanLepage, sorry to reply late, wow thank u for packing codesnap to nixpkgs. 

The `generator.so` is build from rust source, and called by Lua, both on Mac OS and Linux, the suffix should be `.so`, so the [script](https://github.com/mistricky/codesnap.nvim/blob/main/scripts/build_generator.sh) just rename the `generator.[dylib | so]` to `generator.so`, it's not a mistake. 

But there is another situation, if the user on Windows, the suffix should be `.dll`, but CodeSnap does not support Windows platform yet, so the filename of `generator` should always be`lua/generator.so` for now.
