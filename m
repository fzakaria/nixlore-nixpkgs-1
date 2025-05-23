From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 23 May 2025 00:07:39 +0000
Message-ID: <395991.rc2103587339@nixpkgs.nixlore.dev>
In-Reply-To: <395991.patch.79794e292f6d@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.patch.79794e292f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2103587339
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -193,8 +193,9 @@ let
>              "${placeholder "out"}/rplugin.vim"
>            ]
>            ++ lib.optionals finalAttrs.wrapRc [
> -            "--add-flags"
> -            "-u ${writeText "init.lua" rcContent}"
> +            "--set-default"
> +            "VIMINIT"
> +            "lua dofile([[${writeText "init.lua" rcContent}]])"

It should be safe to assume a nix store path won't contain `'`, `"`, _or_ `]` characters, since NAR hashes won't and the filename doesn't.

Would using normal quotes be more readable?

```suggestion
            "lua dofile('${writeText "init.lua" rcContent}')"
```

If we wanted to be safe, we could use `lib.generators.toLua` to escape the string. Internally, `toLua` uses `builtins.toJSON` to serialise strings.

```suggestion
            "lua dofile(${toLua { } (writeText "init.lua" rcContent)})"
```

Or

```suggestion
            "lua dofile(${toJSON (writeText "init.lua" rcContent)})"
```

This could be useful when a non-default nix store is used, as such a store path could potentially contain unexpected characters.
