From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Fri, 21 Jun 2024 09:32:33 +0000
Message-ID: <321030.rc1648688546@nixpkgs.nixlore.dev>
In-Reply-To: <321030.rc1646661431@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.rc1646661431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1648688546
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -400,6 +403,50 @@
> [...]
> +      postInstall = let
> +        extension = if stdenv.isDarwin then "dylib" else "so";
> +      in ''
> +        cp ${codesnap-lib}/lib/libgenerator.${extension} lua/generator.so
> +      '';
> +
> +      doInstallCheck = true;
> +      nvimRequireCheck = "codesnap";

> If you are really motivated by this you can contribute to upstream, otherwise maybe just add `nvimRequireCheck = "codesnap"`.

This is what is already done in this PR. Do you want me to add anything else ?
