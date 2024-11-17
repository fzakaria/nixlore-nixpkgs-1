From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 11:29:33 +0000
Message-ID: <352277.rc1845414780@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.1f3f8e2cce4b@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.1f3f8e2cce4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845414780
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2745,6 +3132,23 @@ in
> [...]
> +    # NOTE: Vim plugin with optional telescope dependency
> +    doCheck = false;
> +  };
> +
> +  vim-ultest = super.vim-ultest.overrideAttrs {
> +    # TODO: remove after 24.11
> +    # NOTE: vim-ultest is no longer maintained.
> +    # You can switch to using neotest (https://github.com/nvim-neotest/neotest) instead.

we have aliases.nix for this to raise warning in runtime. or we shouldn't do that until 24.11?
