From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: also move queries
Date: Mon, 24 Jun 2024 13:52:07 +0000
Message-ID: <321550.c2186636364@nixpkgs.nixlore.dev>
In-Reply-To: <321550@nixpkgs.nixlore.dev>
References: <321550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2186636364
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the koka grammar puts its queries directly in "queries" folder https://github.com/mtoohey31/tree-sitter-koka/tree/main/queries
but some others puts it in a folder expected by neovim like https://github.com/tjdevries/tree-sitter-lua/tree/master/queries/lua .

I think your approach is the correct one since that's how official treesitter grammars are packaged.

Could you check if tjdevries is the odd one ? 
for instance fail if `[ -d queries/{name} ]` exists and the number of failed builds will show us the number of grammars conceived only for neovim and if it's a big enough number we might want to address it.
