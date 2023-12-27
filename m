From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix source download
Date: Wed, 27 Dec 2023 13:56:47 +0000
Message-ID: <277063.c1870329607@nixpkgs.nixlore.dev>
In-Reply-To: <277063@nixpkgs.nixlore.dev>
References: <277063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277063#issuecomment-1870329607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the sources are mirrored on github as described by the author. https://invisible-island.net/personal/git-exports.html https://github.com/ThomasDickey/ncurses-snapshots
> > this is listed on the project homepage under `Other Resources` https://invisible-island.net/ncurses/ncurses.html
>
> Ok... Any GitHub tarball you would consider as equivalent to the currently used source code? https://github.com/ThomasDickey/ncurses-snapshots/archive/refs/tags/v6_3_20220507.tar.gz (which would come to mind according to the versioning scheme) seems to differ.

the contents of the tarballs are identical:
```console
curl -O https://web.archive.org/web/20230313165752/https://invisible-island.net/archives/ncurses/current/ncurses-6.3-20220507.tgz
curl -OL https://github.com/ThomasDickey/ncurses-snapshots/archive/refs/tags/v6_3_20220507.tar.gz
tar xf ncurses-6.3-20220507.tgz
tar xf v6_3_20220507.tar.gz
diff <(cd ncurses-6.3-20220507 && find . -type f -print0 |xargs -0 -n1 sha256sum|sort) <(cd ncurses-snapshots-6_3_20220507/ && find . -type f -print0 |xargs -0 -n1 sha256sum|sort)

```
