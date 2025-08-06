From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:17:26 +0000
Message-ID: <380691.rc2258059452@nixpkgs.nixlore.dev>
In-Reply-To: <380691.patch.675470ee833b@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.patch.675470ee833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258059452
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -33,55 +36,51 @@ vim-full.customize {
> [...]
>      # manually loadable by calling `:packadd $plugin-name`
>      # however, if a Vim plugin has a dependency that is not explicitly listed in
>      # opt that dependency will always be added to start to avoid confusion.
> -    opt = [
> -      phpCompletion
> -      elm-vim
> -    ];
> +    opt = [ phpCompletion elm-vim ];

This will fail `treefmt`. It now formats markdown codeblocks using nixfmt.
