From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-spectre: build spectre_oxi
Date: Wed, 03 Jan 2024 22:35:54 +0000
Message-ID: <277567.rc1441047562@nixpkgs.nixlore.dev>
In-Reply-To: <277567.patch.79677daf019c@nixpkgs.nixlore.dev>
References: <277567@nixpkgs.nixlore.dev> <277567.patch.79677daf019c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277567#discussion_r1441047562
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -908,9 +908,32 @@
> [...]
>  
> -  nvim-spectre = super.nvim-spectre.overrideAttrs {
> -    dependencies = with self; [ plenary-nvim ];
> -  };
> +  nvim-spectre = super.nvim-spectre.overrideAttrs
> +    (old:
> +      let
> +        spectre_oxi = rustPlatform.buildRustPackage

make it available in passthru in case one want to change it/override it.
