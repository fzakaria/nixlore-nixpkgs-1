From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.nvim-treesitter: pin to stable release
Date: Tue, 23 Jan 2024 12:23:47 +0000
Message-ID: <283190.rc1463206608@nixpkgs.nixlore.dev>
In-Reply-To: <283190@nixpkgs.nixlore.dev>
References: <283190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283190#discussion_r1463206608
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -43,7 +43,16 @@ let
> [...]
> -{
> +rec {
> +  inherit (neovim.passthru.unwrapped) version;
> +
> +  src = fetchFromGitHub {
> +    owner = "nvim-treesitter";
> +    repo = "nvim-treesitter";
> +    rev = "refs/tags/v${version}";

The tag appears long after the release of neovim, actually there is no nvim-treesitter tag until there is a breaking change. 
So I think for now it might be best to maintain the tag manually in pkgs/applications/editors/vim/plugins/vim-plugin-names 
We should invest time in running all the testsuites/checkhealth to check if the grammars work
