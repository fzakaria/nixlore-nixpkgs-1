From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Sat, 16 Nov 2024 19:16:47 +0000
Message-ID: <356517.rc1845206705@nixpkgs.nixlore.dev>
In-Reply-To: <356517@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#discussion_r1845206705
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1804,8 +1805,20 @@ in
> [...]
> +      plenary-nvim
> +    ];
>      nvimRequireCheck = "orgmode";
> +    postInstall = ''
> +      mkdir -p tests/.deps/plugins
> +      cp -r ${self.plenary-nvim} tests/.deps/plugins/plenary
> +    '';
> +    nvimTestCheck = "tests/test.lua";

this level of abstraction is hard to implement IMO. Plugins are still standarding their test runners. You can have a look at a few testssuites I run in the overrides.nix (lua or vim, dont remember) and they all need some tweaking.
Hopefully in the future, plugins will converge and `make test` or `busted` or `luarocks test` would be enough.
