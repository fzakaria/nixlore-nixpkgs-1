From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Tue, 03 Sep 2024 04:24:13 +0000
Message-ID: <339076.c2325578163@nixpkgs.nixlore.dev>
In-Reply-To: <339076@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#issuecomment-2325578163
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PerchunPak thanks for opening the PR and apologies for my carelessness breaking people's setups!
> 
> The PR looks good, was pretty much exactly what I had in mind as well. Do you know what would happen before #319233 if multiple grammars with the same name were included? I'm assuming it would take the _last_ grammar in the list (the last one to overwrite with `cp`) so we can get the same semantics with `ln -sf`, and people seemed to be fine with this.
> 
> > > I think ln -sf would be best because then it would be guaranteed to filter ALL cases where the collision would have occured, as hacky as it feels.
> > 
> > 
> > I don't think so, yes it filters all cases, but it actually just silently fails (who knows which grammar it will choose?). I think norg overlay should use grammar from nixpkgs or somehow remove nixpkgs' norg grammar. Will explore solutions tomorrow
> 
> I agree that we can do better than silently overwriting. I don't personally use alternative tree-sitter grammars, and don't have much of an opinion so I'll defer to @BirdeeHub who seems to know more about this. My personal opinion is that builds failing seem to be more annoying than using the wrong grammar, and if one is so picky about tree-sitter grammars then one can manage the plugins outside of the `nvim-treesitter.withAllGrammars` mechanism.

In theory, yes ln -sf should just overwrite it with the last one in the list, it does concatStringSep "\n" so it would lay them out in the same order as the list did.

This PR does the same thing, technically it could miss filtering stuff and still get an error, but with lib.getName it shouldnt miss any.

It kinda doesnt matter a ton. We DO need to filter it somehow, but as far as I can tell, ln -sf and this commit but with lib.getName are functionally identical because lib.getName SHOULD get what is to become the filename
