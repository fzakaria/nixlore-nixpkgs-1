From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] doc/neovim: better document the wrappers
Date: Fri, 17 Jan 2025 01:08:53 +0000
Message-ID: <373805.rc1919424995@nixpkgs.nixlore.dev>
In-Reply-To: <373805.patch.3cfdac0f3258@nixpkgs.nixlore.dev>
References: <373805@nixpkgs.nixlore.dev> <373805.patch.3cfdac0f3258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373805#discussion_r1919424995
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -33,7 +51,78 @@ neovim-qt.override {
>  }
>  ```
>  
> +You can use the new unstable wrapper but the interface may change:
> +- `autoconfigure`: certain plugins need a custom configuration to work with nix.
> +For instance, `sqlite-lua` needs `g:sqlite_clib_path` to be set to work. Nixpkgs historically patched these in the plugins with several drawbacks: harder maintainance and making upstream work harder. Per convention, these mandatory bits of configuration are bookmarked in nixpkgs in `passthru.initLua`. Enabling `autoconfigure` adds automatically the snippets required for the plugins to work.

```suggestion
For instance, `sqlite-lua` needs `g:sqlite_clib_path` to be set to work. Nixpkgs historically patched these in the plugins with several drawbacks: harder maintenance and making upstream work harder. Per convention, these mandatory bits of configuration are bookmarked in nixpkgs in `passthru.initLua`. Enabling `autoconfigure` automatically adds the snippets required for the plugins to work.
```
