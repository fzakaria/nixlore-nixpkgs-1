From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Fri, 15 Dec 2023 12:29:46 +0000
Message-ID: <270997.c1857808428@nixpkgs.nixlore.dev>
In-Reply-To: <270997@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#issuecomment-1857808428
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `repo = pname;` suggestion was based on https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming, more specifically:
> 
> > There are a few naming guidelines:
> > 
> > * The pname attribute should be identical to the upstream package name.

First, your reasoning is backwards. If `pname` should be determined by the upstream package name, then your suggestion should be `pname = repo` or `pname = src.repo`, not the reverse.
(And no, `a=b` is not the same as `b=a`.)

Second, even under this rule `repo` is identical to `pname`, therefore your "fixup" is redundant.

Third, the text does not say we should write `repo = pname` always when possible.

Fourth, it is not always that the GitHub repo link has the same name of the upstream package name.

An example was the now-defunct `pil`, the Python Imaging Library. Its "upstream package name" was `pil`, however the tarball was named `Imaging-${version}.tgz`. I would like to see how `repo = pname` would help in this case.

Another more modern example is OpenMSX...

Fifth, Nix is not a macro substitution language. Trying to parameterize everything does more harm than good.

> 
> and [5.3k other files in the repo](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22repo+%3D+pname%22&type=code).

5k files in a repo with 31k files? This is not a huge evidence.

Even if we pick only [`repo =` appearances](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22repo+%3D%22&type=code), we have 14k, way more than double. Therefore, the number of  appearances of `repo =  pname` is smaller than the rest.
 
Also, those appearances of `= pname` serve to nothing besides creating harmful in-code dependencies.

> I'm new to nix and nixpkgs so I don't know if the consensus/best practices have changed.

`repo = pname` was never a "best practice", as I have shown in the countings above.

Indeed, as I have said, it creates harmful dependencies.
An example would be Lomiri, a revamp of Mir. Its original repo was in https://github.com/ubports/mir, because they did not rename the old repo, but merely continued the development.

If you wrote things like `repo = pname`, you would be forced to look at all occurrences of `pname` in the whole code, just because now `pname` has no real connection to the rest of code.
