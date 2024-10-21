From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-sexp: init at 2024-06-07
Date: Mon, 21 Oct 2024 15:55:15 +0000
Message-ID: <348811.rc1809086338@nixpkgs.nixlore.dev>
In-Reply-To: <348811.rc1808964372@nixpkgs.nixlore.dev>
References: <348811@nixpkgs.nixlore.dev> <348811.rc1808964372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348811#discussion_r1809086338
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1669,6 +1669,18 @@ in
>  
>    nvim-treesitter-parsers = lib.recurseIntoAttrs self.nvim-treesitter.grammarPlugins;
>  
> +  nvim-treesitter-sexp = super.nvim-treesitter-sexp.overrideAttrs {
> +    dependencies = with self; [
> +      (nvim-treesitter.withPlugins (p: [

I guess I'd be curious if the nvimRequireCheck passes without declaring the treesitter dependency.
