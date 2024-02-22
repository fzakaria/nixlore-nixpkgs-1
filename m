From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: don't replace existing passthru
Date: Thu, 22 Feb 2024 23:02:01 +0000
Message-ID: <290707.rc1500041930@nixpkgs.nixlore.dev>
In-Reply-To: <290707.patch.9038d693d66f@nixpkgs.nixlore.dev>
References: <290707@nixpkgs.nixlore.dev> <290707.patch.9038d693d66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290707#discussion_r1500041930
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -51,6 +51,8 @@ in
>    passthru = {
>      inherit builtGrammars allGrammars grammarToPlugin withPlugins withAllGrammars;
>  
> +    vimPlugin = true;

this is too ad-hoc. Doing   `passthru = (super.nvim-treesitter.passthru or { }) // { .. }` (like for meta) should be more-robust.
