From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 17:32:40 +0000
Message-ID: <359307.rc1858972269@nixpkgs.nixlore.dev>
In-Reply-To: <359307.rc1858869388@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev> <359307.rc1858869388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858972269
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

Turns out `guard-collection` only depends on `guard-nvim` in tests (do we have something like `nativeCheckInputs` for neovim plugins?).

Almost all if not all people who use this plugin, use `guard-collection`, and who didn't specify it as a dependency will get a slightly annoying warning, for example *[Guard]: "yapf": needs nvimdev/guard-collection to access builtin configuration*.

However I do understand that it is technically an optional dependency and the correct thing is to not specify as a strict dependency, thanks for pointing that out :)

Also:
```diff
-  guard-collection = super.guard-nvim.overrideAttrs {
+  guard-collection = super.guard-collection.overrideAttrs {
```
