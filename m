From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Sun, 23 Mar 2025 22:10:04 +0000
Message-ID: <392471.rc2009270195@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2009270195
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3519,7 +3519,7 @@ in
>    vim2nix = buildVimPlugin {
>      pname = "vim2nix";
>      version = "1.0";
> -    src = ./vim2nix;
> +    src = ./non-generated/vim2nix;
>      dependencies = [ self.vim-addon-manager ];
>    };

Should package definitions that aren't "overriding" anything be move out of `overrides.nix` and into another file?

I wonder if we could take a semi-automated approach, similar in principal to other by-name trees, where each directory in `non-generated` gets imported into `vimPlugins` via `callPackage`, using the directory name as the plugin attr name.
