From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 03 Oct 2025 15:45:29 +0000
Message-ID: <421125.c3366237485@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3366237485
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I agree this is the case, but I do not think this is a problem here. I think of this similarly to the 'website' metadata URL: this has the website of the upstream software, not of the package 'in nixpkgs'.
> 
> @raboof well the distinction is a nixpkgs package isn't going to have it's very own website, but it can have (and hopefully will in the future have) it's own pURL. It's accurate to describe the meta.website as the website for the upstream software. The pURL of the upstream software or source should truthfully be where the source code is developed as the "source of truth" for lack of a better term. The main language repository is a sensible place to look for relation but not every ecosystem has a main language repo.
> 
> Say there's a project that has official artifacts pushed to NPM and they have an official Flatpak too. Would the referential `pURL` be the npm one or the flatpak one? It makes much more sense to be where the source code came from.

all of them, by default just drv.src.meta which can get enhanced by the maintainer (purls = list, purl = single element). The code enables to have multiple by intention, as all of them are valid and the maintainer can choose which fits most. Once one of them is referenced by a CVE, you have a match.

```
purls = ["pkg:npm" "pkg:flatpak" "pkg:github"]
purl = "pkg:github"
```
