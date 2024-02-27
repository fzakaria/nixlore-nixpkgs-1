From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Tue, 27 Feb 2024 07:38:13 +0000
Message-ID: <291678.c1965951480@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-1965951480
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My setup is not to complex:
1. Start neovim with enabled highlighter of plugin nvim-treesitter
2. open a c file and then you see lua errors

Finding the issue of an outdated tree-sitter-c parsers, caused some time.

I think the existing design has some flaws:
1. Do not bundle the same package more than once
2. For a wrapped derivation, do not depend on a package, which is not needed during compile time.
