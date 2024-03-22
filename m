From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 22 Mar 2024 20:33:46 +0000
Message-ID: <293838.c2015866246@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2015866246
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, this is not the crux of matter: src should have a meta.repositories field.

for what purpose?

you seem to have a problem with the existing behavior of fetchers, which i think is out of the scope of this issue.

> The default of empty list was suggested, wasn't it?

none of the other meta attributes default to `null` or an empty list, so i would like to keep things consistent.

> Indeed it was precisely what would happen in cases when src has no meta.homepage

no, it is not.  if no explicit value is given, and `src.meta.homepage` is not set, then `meta.repository` will not be set either.  trying to access it in this case will raise an error (this behavior is in line with other metadata fields).

> Further, if I am correct on my suppositions, it would require less than a hundred lines of diff. And this being conservative: there are 40 directories called pkgs/build-support/fetch*. If each one has only 3 files each, and each one requiring one line of code, it would be 120 changes

hold on, i thought you wanted each package to explicitly set its own `meta.repository`?

in any case, 120 is a lot more than 15, an i like to keep my PRs small to minimize the possibility of conflicts, and to make them easy to review.
