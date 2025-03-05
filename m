From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.orgmode: fix tree-sitter-org error
Date: Wed, 05 Mar 2025 08:38:31 +0000
Message-ID: <387235.rc1980936290@nixpkgs.nixlore.dev>
In-Reply-To: <387235.patch.91943aaa5ff3@nixpkgs.nixlore.dev>
References: <387235@nixpkgs.nixlore.dev> <387235.patch.91943aaa5ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387235#discussion_r1980936290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1114,15 +1114,13 @@ in
> [...]
>      # Patch in tree-sitter-orgmode dependency
>      postPatch = ''
> -      substituteInPlace lua/orgmode/utils/treesitter/install.lua \
> +      substituteInPlace lua/orgmode/utils/treesitter/install.lua lua/orgmode/health.lua \
>          --replace-fail \
>            "pcall(vim.treesitter.language.add, 'org')" \
> -          "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
> +          "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)" \

```suggestion
          "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
```
Why adding this trailing `\`?
