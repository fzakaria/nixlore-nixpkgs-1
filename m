From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.orgmode: fix tree-sitter-org error
Date: Mon, 17 Feb 2025 18:35:20 +0000
Message-ID: <382882.rc1958669137@nixpkgs.nixlore.dev>
In-Reply-To: <382882.patch.11377d720972@nixpkgs.nixlore.dev>
References: <382882@nixpkgs.nixlore.dev> <382882.patch.11377d720972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382882#discussion_r1958669137
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1110,6 +1110,16 @@ in
> [...]
>  
> +  orgmode = prev.orgmode.overrideAttrs (oa: {
> +    # Patch in tree-sitter-orgmode dependency
> +    postPatch = ''
> +      substituteInPlace lua/orgmode/config/init.lua \
> +        --replace-fail \
> +          "pcall(vim.treesitter.language.add, 'org')" \
> +          "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${(final.tree-sitter-orgmode.lua.luaversion)}/parser/org.so'}) end)"

Why `${()}` for the second interpolation?


```suggestion
          "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
```
