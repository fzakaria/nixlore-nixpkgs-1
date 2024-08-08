From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2024-08-07
Date: Thu, 08 Aug 2024 11:00:23 +0000
Message-ID: <333087.c2275539359@nixpkgs.nixlore.dev>
In-Reply-To: <333087@nixpkgs.nixlore.dev>
References: <333087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333087#issuecomment-2275539359
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This could be fixed with a `export HOME=$(mktemp -d)"` in the `preBuild`.
> 
> This is exactly what I have tried, but it wasn't enough...

After that fix it fails to compile the parser.
`luarocks-build-treesitter-parser` 5.0 uses `tree-sitter-cli` (`tree-sitter build`) to build parsers.
You could try rolling back the `luarocks-build-treesitter-parser` update for now.
This needs to be fixed upstream in tree-sitter-norg.

- https://github.com/nvim-neorg/tree-sitter-norg/issues/68
