From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-03-14
Date: Fri, 14 Mar 2025 17:15:11 +0000
Message-ID: <389851.c2725291452@nixpkgs.nixlore.dev>
In-Reply-To: <389851@nixpkgs.nixlore.dev>
References: <389851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389851#issuecomment-2725291452
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use flake.

```nix
      lua = super.lua.override {
        packageOverrides = luaself: luaprev: {
          orgmode = luaprev.orgmode.overrideAttrs (old: {
            version = "0.5.2-1";
            rockspecVersion = "0.5.2-1";
            knownRockspec =
              (super.fetchurl {
                url = "mirror://luarocks/orgmode-0.5.2-1.rockspec";
                sha256 = "0ljb27lc1w3464l7fnyn051zvi9nzbxzq8qnx83i135r5jl7ls3d";
              }).outPath;
            src = super.fetchzip {
              url = "https://github.com/nvim-orgmode/orgmode/archive/0.5.2.zip";
              sha256 = "0f66nfl8agnk9765p79xr0b2qvyqx8z46rzcf0y349q8fs681kp6";
            };
            postPatch = ''
              substituteInPlace lua/orgmode/config/init.lua \
                --replace-fail \
                "require('orgmode.utils.treesitter.install').install()" \
                "pcall(function() vim.treesitter.language.add('org', { path = '${luaself.tree-sitter-orgmode}/lib/lua/${luaself.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)" \
                --replace-fail \
                "require('orgmode.utils.treesitter.install').reinstall()" \
                "pcall(function() vim.treesitter.language.add('org', { path = '${luaself.tree-sitter-orgmode}/lib/lua/${luaself.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
            '';
          });
          tree-sitter-orgmode = luaprev.tree-sitter-orgmode.overrideAttrs (old: {
            version = "2.0.0-1";
            rockspecVersion = "2.0.0-1";
            knownRockspec =
              (super.fetchurl {
                url = "mirror://luarocks/tree-sitter-orgmode-2.0.0-1.rockspec";
                sha256 = "1vgn8nxb3xjns30agbk0zz29ixf31ipvyl3q12lb5girhrwx43y0";
              }).outPath;
            src = super.fetchzip {
              url = "https://github.com/nvim-orgmode/tree-sitter-org/archive/2.0.0.zip";
              sha256 = "1yw4f4gd80dg9cc5m1d7abl22psgkssbxa2nrb7v5ay4zc0b3s7r";
            };
          });
        };
      };
      luaPackages = self.lua.pkgs;
```

this with

```nix
  orgmode = pkgs.neovimUtils.buildNeovimPlugin {
    luaAttr = pkgs.luaPackages.orgmode;
  };
```

works. I don't know why I need to call buildNeovimPlugin again... So please use this

```nix
            postPatch = ''
              substituteInPlace lua/orgmode/config/init.lua \
                --replace-fail \
                "require('orgmode.utils.treesitter.install').install()" \
                "pcall(function() vim.treesitter.language.add('org', { path = '${luaself.tree-sitter-orgmode}/lib/lua/${luaself.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)" \
                --replace-fail \
                "require('orgmode.utils.treesitter.install').reinstall()" \
                "pcall(function() vim.treesitter.language.add('org', { path = '${luaself.tree-sitter-orgmode}/lib/lua/${luaself.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
            '';
```
