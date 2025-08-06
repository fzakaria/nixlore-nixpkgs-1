From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 20:00:02 +0000
Message-ID: <380691.rc2258153763@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258089619@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258089619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258153763
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -182,6 +182,12 @@ in
> [...]
>        plenary-nvim
>      ];
> +    nvimSkipModules = lib.optionals stdenv.hostPlatform.isDarwin [
> +      # Tries to spawn a server on darwin and fails because "address already in use"
> +      "advanced_git_search.fzf.previewers.init"
> +      "advanced_git_search.fzf.pickers.init"
> +      "advanced_git_search.fzf.pickers.utils"
> +    ];

I guess so, will drop from this PR as the fix should probably be applied to fzf-lua, not plugins that use it
