From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Thu, 20 Jun 2024 20:32:55 +0000
Message-ID: <321030.rc1648096297@nixpkgs.nixlore.dev>
In-Reply-To: <321030.rc1646661431@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.rc1646661431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1648096297
X-GitHub-Login: teto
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

No just the code. It's not hard: nvimRequireCheck starts nvim with `:lua require'<nvimRequireCheck-value>'` while vimCommandHook starts nvim with `:vimCommandHook`
