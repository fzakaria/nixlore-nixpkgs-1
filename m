From: "CnTeng" <CnTeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Mon, 09 Sep 2024 00:53:09 +0000
Message-ID: <332758.c2336906322@nixpkgs.nixlore.dev>
In-Reply-To: <332758@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#issuecomment-2336906322
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is due to https://github.com/mistweaverco/kulala.nvim/issues/213, the treesitter-http in nixpkgs is old, waiting for https://github.com/NixOS/nixpkgs/pull/337299.

I think everyone using Treesitter has installed it individually. Maybe, we can make a treesitter deps config to make sure the parser adding to vimPlugins.nvim-treesitter.withPlugins. And then, those parser will combine to one dir successfully.
like 
```nix
kulala-nvim = super.kulala-nvim.overrideAttrs {
    buildInputs = [ curl ];
    treesitterDependencies = (p: with p; [ http ]); 
    postPatch = ''
      substituteInPlace lua/kulala/graphql/init.lua \
        --replace '"curl"' '"${lib.getExe curl}"'
      substituteInPlace lua/kulala/parser/init.lua \
        --replace '"curl"' '"${lib.getExe curl}"'
    '';
  };
```
