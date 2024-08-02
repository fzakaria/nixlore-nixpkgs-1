From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] analyzeMFT: init at 4.0.0
Date: Fri, 02 Aug 2024 21:47:58 +0000
Message-ID: <331325.c2266184344@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325#issuecomment-2266184344
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I looked deeper into the upstream repo and I and I am quite confused:
> > > > 
> > > > * `README` on `master` branch says:
> > > >   > Current version: 2.1 Beta/Testing Version: 3.0
> > > > * `CHANGES` on `master` branch only mentions _2.x_ versions
> > > > * I could not find any trace of 3.x anywhere
> > > > * The tagged versions are `v4.0` `v2.1.0` and `v2.0.4`, but only `v2.1.0` has a proper release
> > > > * `v4.0` has a completely different `CHANGES` file
> > > > * [PyPI](https://pypi.org/project/analyzeMFT/#history) has `2.0.19` as the latest version
> > > > 
> > > > On top of that, _setuptoolsCheckPhase_ for `v4.0` fail in CI (and locally) for a (probable) circular import.
> > > > Not sure how to proceed at this point.
> > > 
> > > 
> > > Ok, weird situation.
> > 
> > 
> > Personally, I would either:
> > 
> > * Use the (apparently) current stable version `v2.1.0`
> > * Ask upstream for clarification on versioning
> > 
> > Or wait for the opinion of someone more experienced with packaging.
> 
> Ok how can i handle this : ./result/bin/analyzeMFT.py -v Version is: v3.0.1 ? Maybe 3.0.1 could be the right way ?

That probably was not updated from the previous version. Changelog for `v4.0` tag says:

> v3.0.1,09/07/2022  - Complete the python3 update (fix unicode related stuff, change shebangs, etc)
> 
> v4.0.0,04/29/2024  - New Maintainer, rework of older Python ideas to new PEPs, added type hinting.

You could use `v4.0`, but at that point the test phase should be skipped (which is not the best of ideas). 

Also, what is written [as a note on the CHANGES file](https://github.com/rowingdude/analyzeMFT/blob/master/CHANGES.md#august-2nd-2024) would suggest some problems with version management.
