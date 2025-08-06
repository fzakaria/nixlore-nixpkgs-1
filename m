From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 20:02:38 +0000
Message-ID: <380691.rc2258158728@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258089619@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258089619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258158728
X-GitHub-Login: khaneliman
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

Still would need to skip the modules from the `vimPlugin` if we want the plugin to be buildable so we don't block it from that bug. Would just do similar to the `nvim-notify` PR and link to the issue.
