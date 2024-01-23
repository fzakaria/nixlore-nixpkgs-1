From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.nvim-treesitter: pin to stable release
Date: Tue, 23 Jan 2024 13:29:39 +0000
Message-ID: <283190.rc1463284664@nixpkgs.nixlore.dev>
In-Reply-To: <283190.rc1463206608@nixpkgs.nixlore.dev>
References: <283190@nixpkgs.nixlore.dev> <283190.rc1463206608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283190#discussion_r1463284664
X-GitHub-Login: GaetanLepage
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

Done !
