From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sun, 07 Apr 2024 10:45:38 +0000
Message-ID: <294933.c2041424949@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041424949
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It's a bit dissastifying to accept that the hash is going to break as part of the automatic update in future. It might be preferable to just accept that we can't syncronise with CRAN for this package in a sensible way and do:
> > > ```
> > >      arrow = old.arrow.overrideAttrs (attrs: {
> > >       src = pkgs.arrow-cpp.src;
> > >       prePatch = "cd r";
> > >       postPatch = ''
> > >         patchShebangs configure
> > >       '';
> > >       buildInputs = attrs.buildInputs ++ [
> > >         pkgs.arrow-cpp
> > >       ];
> > >     });
> > > ```
> > > 
> > > 
> > >     
> > >       
> > >     
> > > 
> > >       
> > >     
> > > 
> > >     
> > >   
> > > Then we won't have any regular breakages.
> > 
> > 
> > If the versions don't match (only if arrow-cpp major version > major rPackages.arrow, we will have breakages, won't we? This will terminate the build process:
> > https://github.com/apache/arrow/blob/6aa33210ecd9773f18ceb775306b79de132b6c6f/r/configure#L191-L192 via calling this script via `Rscript` https://github.com/apache/arrow/blob/6aa33210ecd9773f18ceb775306b79de132b6c6f/r/tools/check-versions.R#L23-L35
> 
> Yeah good idea @jbedo the releases are synchronised like at stage @b-rodrigues posted above (https://github.com/apache/arrow/tree/a61f4af724cd06c3a9b4abd20491345997e532c0) , so they are likely building. Means we never have the CRAN state but it will likely work.

What do we do with the version of arrow here where we'll have a mismatch in source and version?: https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/development/r-modules/cran-packages.nix
