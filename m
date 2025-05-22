From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Thu, 22 May 2025 23:48:57 +0000
Message-ID: <395991.rc2103573966@nixpkgs.nixlore.dev>
In-Reply-To: <395991.patch.79794e292f6d@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.patch.79794e292f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2103573966
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -33,4 +33,6 @@
>  
>  ### Additions and Improvements {#sec-nixpkgs-release-25.11-lib-additions-improvements}
>  
> -- Create the first release note entry in this section!
> +- Neovim Wrapper: Added support for `vim.o.exrc` setting,
> +  as well as `VIMINIT` environment variable and the sourcing of `sysinit.vim`.
> +  See neovim help page `:help startup` for more information, as well as [the nixpkgs neovim wrapper documentation](../languages-frameworks/neovim.section.md)

1. Grammar nits (extra "the"s, etc)
2. I don't think you can link to manual sections like that, you should use `#` anchors.
  Here, I think you either want the main `#neovim` section, or the more specific `#neovim-custom-configuration` sub-section.
3. We can have an external link to [nvim's help](https://neovim.io/doc/user/starting.html#startup).
4. The doc's README [suggests having one line per sentence](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line), with no wrapping.
  If you want a paragraph break, use a blank line. But double check with `devmode` that paragraph breaks render correctly within list items (GFM doesn't allow it, but maybe commonmark used by the docs does?)

```suggestion
- Neovim Wrapper: Added support for the `vim.o.exrc` option, as well as the `VIMINIT` environment variable, and sourcing of `sysinit.vim`.

  See the neovim help page [`:help startup`](https://neovim.io/doc/user/starting.html#startup) for more information, as well as [the nixpkgs neovim wrapper documentation](#neovim-custom-configuration)
```

You can also do `[](#neovim-custom-configuration)` (or `[](#neovim)` for the [top of the section](https://nixos.org/manual/nixpkgs/unstable/#neovim)); if you leave the link text empty the manual auto-poulates it with the appropriate heading text.
