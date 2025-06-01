From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sun, 01 Jun 2025 01:34:09 +0000
Message-ID: <412589.rc2118560768@nixpkgs.nixlore.dev>
In-Reply-To: <412589.rc2118177379@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev> <412589.rc2118177379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#discussion_r2118560768
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/esbenp.prettier-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/esbenp.prettier-vscode/default.nix
> @@ -19,11 +19,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
>  
> -  buildInputs = [ nodePackages.prettier ];
> +  buildInputs = [ prettier ];
>  
>    postInstall = ''
>      cd "$out/$installPrefix"
> -    jq '.contributes.configuration.properties."prettier.prettierPath".default = "${nodePackages.prettier}/lib/node_modules/prettier"' package.json | sponge package.json
> +    jq '.contributes.configuration.properties."prettier.prettierPath".default = "${prettier}/lib/node_modules/prettier"' package.json | sponge package.json

We're not using the prettier executable.
