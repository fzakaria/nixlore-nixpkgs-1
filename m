From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Sat, 16 Nov 2024 22:22:15 +0000
Message-ID: <356517.rc1845250820@nixpkgs.nixlore.dev>
In-Reply-To: <356517.rc1845206035@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev> <356517.rc1845206035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#discussion_r1845250820
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1804,8 +1805,20 @@ in
> [...]
> +      nvim-treesitter-parsers.org
> +      # tree-sitter-grammars.tree-sitter-org-nvim
> +      plenary-nvim
> +    ];
>      nvimRequireCheck = "orgmode";
> +    postInstall = ''
> +      mkdir -p tests/.deps/plugins
> +      cp -r ${self.plenary-nvim} tests/.deps/plugins/plenary

Yeah, I didn't like it either. I was just trying to get around their hardcoded check for finding a plugin folder in that location. Just wanted to see the test suite run.
