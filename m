From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Fri, 21 Jun 2024 09:30:53 +0000
Message-ID: <321030.rc1648686556@nixpkgs.nixlore.dev>
In-Reply-To: <321030.rc1646661431@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.rc1646661431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1648686556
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

@eljamm wow nice ! you are trying a more elaborate test than vimCommandHook or nvimRequireCheck in which case you will need to write your own `checkPhase`. 
The test you tried to write shouldn't live in nixpkgs IMO, it should be a basic test that codesnap upstream already has and we should just run it.
 Now I can't find a testsuite in their repo (dont they have tests) ?  If you are really motivated by this you can contribute to upstream, otherwise maybe just add `nvimRequireCheck = "codesnap"`.

You can check what it does in  pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
