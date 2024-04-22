From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teto/haskell tools nvim enable tests
Date: Mon, 22 Apr 2024 16:05:09 +0000
Message-ID: <302147.c2070040170@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147#issuecomment-2070040170
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe neovim plugins shouldn't have lua > 5.1 listed as supported?
> 
> in the lua package set, we dont know it's a neovim plugin (we could look at the rockspec tags/labels "neovim" ?). We follow the plugin recommendation. We could have haskell-tools.nvim requires lua == 5.1 then ?

:thinking: Perhaps it would make sense for `luarocks-tag-release` to specify `lua == 5.1` if both the following conditions are true:

- No lua dependency has been explicitly specified
- One of the labels is `neovim` (indicating that it's a Neovim plugin).
  This is either set via an input or picked up from the GitHub repo metadata.

Is there any case in which we would want to be able to build a Neovim plugin for any other lua versions?
