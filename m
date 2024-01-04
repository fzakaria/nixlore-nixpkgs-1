From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-spectre: build spectre_oxi
Date: Thu, 04 Jan 2024 07:59:37 +0000
Message-ID: <277567.rc1441440010@nixpkgs.nixlore.dev>
In-Reply-To: <277567.rc1441047562@nixpkgs.nixlore.dev>
References: <277567@nixpkgs.nixlore.dev> <277567.rc1441047562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277567#discussion_r1441440010
X-GitHub-Login: GaetanLepage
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

Good idea !
