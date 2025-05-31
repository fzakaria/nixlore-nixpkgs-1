From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sat, 31 May 2025 19:19:28 +0000
Message-ID: <412589.rc2118177379@nixpkgs.nixlore.dev>
In-Reply-To: <412589.patch.0e0ac8143c0a@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev> <412589.patch.0e0ac8143c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#discussion_r2118177379
X-GitHub-Login: drupol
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

I guess we can now use `${lib.getExe prettier}` ?
