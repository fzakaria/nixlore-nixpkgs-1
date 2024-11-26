From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 17:34:21 +0000
Message-ID: <359307.rc1858976090@nixpkgs.nixlore.dev>
In-Reply-To: <359307.rc1858869388@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev> <359307.rc1858869388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858976090
X-GitHub-Login: khaneliman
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

> Turns out `guard-collection` only depends on `guard-nvim` in tests (do we have something like `nativeCheckInputs` for neovim plugins?).
> 
> Almost all if not all people who use this plugin, use `guard-collection`, and who didn't specify it as a dependency will get a slightly annoying warning, for example _[Guard]: "yapf": needs nvimdev/guard-collection to access builtin configuration_.
> 
> However I do understand that it is technically an optional dependency and the correct thing is to not specify as a strict dependency, thanks for pointing that out :)
> 
> Also:
> 
> ```diff
> -  guard-collection = super.guard-nvim.overrideAttrs {
> +  guard-collection = super.guard-collection.overrideAttrs {
> ```

Thanks, I can fix that.

but, I see these failures with it not a dependency:

> Require check failed for the following 21 modules:
       >   - guard-collection.linter.clang-tidy
       >   - guard-collection.linter.codespell
       >   - guard-collection.linter.detekt
       >   - guard-collection.linter.eslint
       >   - guard-collection.linter.eslint_d
       >   - guard-collection.linter.flake8
       >   - guard-collection.linter.golangci_lint
       >   - guard-collection.linter.hadolint
       >   - guard-collection.linter.hlint
       >   - guard-collection.linter.init
       >   - guard-collection.linter.ktlint
       >   - guard-collection.linter.luacheck
       >   - guard-collection.linter.mypy.base
       >   - guard-collection.linter.mypy.init
       >   - guard-collection.linter.pylint
       >   - guard-collection.linter.rubocop
       >   - guard-collection.linter.ruff
       >   - guard-collection.linter.selene
       >   - guard-collection.linter.shellcheck
       >   - guard-collection.linter.sqlfluff
       >   - guard-collection.linter.stylelint
