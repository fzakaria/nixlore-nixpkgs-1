From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-tinygit: init at 2025-03-30
Date: Mon, 31 Mar 2025 14:07:33 +0000
Message-ID: <394884.c2766359647@nixpkgs.nixlore.dev>
In-Reply-To: <394884@nixpkgs.nixlore.dev>
References: <394884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394884#issuecomment-2766359647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Interestingly, the module `` fails at `require`ing with:
> > ```
> > E5108: Error executing lua ...cope.nvim-scm-1-unstable-scm-1/lua/telescope/pickers.lua:5: module 'plenary.async' not found
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > even though I added `telescope-nvim` to `dependencies`. For context, `plenary-nvim` is a dependency of `telescope-nvim`.
> > Interestingly, adding it to `checkInputs` instead solves the issue. So it might suggest that `dependencies` is not propagating dependencies correctly.
> > cc @MattSturgeon @khaneliman @mrcjkb @teto
> 
> We don't propagate dependencies for the require check, we just include the plugins that are list as dependencies, buildInputs, checkInputs, in the `rtp`. That came up during initial implementation, but haven't gotten around to implementing that.. forgot about it. So, even though we list `dependencies` for `telescope-nvim` we only grab `telescope-nvim` itself because its the only thing listed.

Ok, thanks for the clarification. I have added it explicitly to the list of `checkInputs`.
