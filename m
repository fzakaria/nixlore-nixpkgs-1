From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:32:36 +0000
Message-ID: <380691.rc2258089619@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r3093902741@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r3093902741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258089619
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

Are you seeing the same issue as https://github.com/NixOS/nixpkgs/issues/431458

Would be a separate PR, too.
