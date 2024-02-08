From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.qpsolvers: specify optional dependencies
Date: Thu, 08 Feb 2024 05:27:04 +0000
Message-ID: <287076.c1933387244@nixpkgs.nixlore.dev>
In-Reply-To: <287076@nixpkgs.nixlore.dev>
References: <287076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287076#issuecomment-1933387244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > thanks. the optional-dependencies bit seems more convoluted and copy / paste than it needs to be. before i closed my change i was looking to take an array of solvers, eg: `open_source_solvers` and generate the key / value pairs but needed more time to figure out how to generate an attribute set eg:
> > ```nix
> > builtins.listToAttrs  (map (f: { name = f.pname; value = f; }) (with python3Packages; [ clarabel cvxopt ]))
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
> > but that just looked convoluted and using `f.pname` seemed wrong.
> 
> That wouldn't work because the keys in the optional-dependencies attrset don't all correspond to the pnames.

they should. i think the one that doesn't is gurobipy and that is named wrong and should be renamed gurobi. also, if it is gurobipy in nixpkgs python it is not clear to me that it is correct to use `gurobi = [ gurobipy ]` in the optional-dependencies.  then again i stepped away from this change because convention around the optional-dependencies seems  ambiguous (to me).
