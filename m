From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 16:33:20 +0000
Message-ID: <359307.rc1858869388@nixpkgs.nixlore.dev>
In-Reply-To: <359307.patch.567a36cf623e@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev> <359307.patch.567a36cf623e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858869388
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1042,8 +1073,11 @@ in
> [...]
> +  guard-collection = super.guard-nvim.overrideAttrs {
> +    dependencies = with self; [ guard-nvim ];
> +  };
> +
>    guard-nvim = super.guard-nvim.overrideAttrs {
> -    dependencies = with self; [ guard-collection ];
>      nvimRequireCheck = "guard";
>    };

Why was this change made? guard.nvim depends on guard-collection: https://github.com/nvimdev/guard.nvim?tab=readme-ov-file#usage
