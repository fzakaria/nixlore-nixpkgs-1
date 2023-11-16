From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neotest: add dependencies
Date: Thu, 16 Nov 2023 20:17:19 +0000
Message-ID: <267847.rc1396285375@nixpkgs.nixlore.dev>
In-Reply-To: <267847.patch.34ef81b3ab89@nixpkgs.nixlore.dev>
References: <267847@nixpkgs.nixlore.dev> <267847.patch.34ef81b3ab89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267847#discussion_r1396285375
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -847,6 +847,10 @@ self: super: {
>      dependencies = with self; [ plenary-nvim ];
>    };
>  
> +  neotest = super.neorg.overrideAttrs {
> +    dependencies = with self; [ FixCursorHold-nvim plenary-nvim ];

Given that the README says it shouldn't be needed after https://github.com/neovim/neovim/pull/20198, I'd remove it.
