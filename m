From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix source download
Date: Wed, 27 Dec 2023 14:02:16 +0000
Message-ID: <277063.c1870334203@nixpkgs.nixlore.dev>
In-Reply-To: <277063@nixpkgs.nixlore.dev>
References: <277063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277063#issuecomment-1870334203
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > the sources are mirrored on github as described by the author. https://invisible-island.net/personal/git-exports.html https://github.com/ThomasDickey/ncurses-snapshots
> > > this is listed on the project homepage under `Other Resources` https://invisible-island.net/ncurses/ncurses.html
> >
> >
> > Ok... Any GitHub tarball you would consider as equivalent to the currently used source code? https://github.com/ThomasDickey/ncurses-snapshots/archive/refs/tags/v6_3_20220507.tar.gz (which would come to mind according to the versioning scheme) seems to differ.
>
> they look identical to me:
>
> ```
> curl -O https://web.archive.org/web/20230313165752/https://invisible-island.net/archives/ncurses/current/ncurses-6.3-20220507.tgz
> curl -OL https://github.com/ThomasDickey/ncurses-snapshots/archive/refs/tags/v6_3_20220507.tar.gz
> tar xf ncurses-6.3-20220507.tgz
> tar xf v6_3_20220507.tar.gz
> diff <(cd ncurses-6.3-20220507 && find . -type f -print0 |xargs -0 -n1 sha256sum|sort) <(cd ncurses-snapshots-6_3_20220507/ && find . -type f -print0 |xargs -0 -n1 sha256sum|sort)
> ```
Ok, then they're probably just compressed differently.

Still, this would change the output hash:
```
$ nix-prefetch-url https://web.archive.org/web/20230313165752/https://invisible-island.net/archives/ncurses/current/ncurses-6.3-20220507.tgz
02y4n4my5qqhw3fdhdjv1zc9xpyglzlzmzjwq2zcwbwv738255ja
path is '/nix/store/0xiwj5b1vsxpzvqw2y16x86ya4k2f36p-ncurses-6.3-20220507.tgz'
$ nix-prefetch-url https://github.com/ThomasDickey/ncurses-snapshots/archive/refs/tags/v6_3_20220507.tar.gz --name ncurses-6.3-20220507.tgz
05wdvik4yrib90w05yp2zsaqmrcbyhb4i493ia6jfyqjgw3q66nn
path is '/nix/store/r2863gdcyki3ibgvxcp2rjm3mrv6lg95-ncurses-6.3-20220507.tgz'
```
Wouldn't this imply larger rebuilds?
