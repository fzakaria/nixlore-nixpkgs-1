From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] texlive.withPackages: build all outputs
Date: Thu, 07 Mar 2024 20:38:50 +0000
Message-ID: <293894.c1984388119@nixpkgs.nixlore.dev>
In-Reply-To: <293894@nixpkgs.nixlore.dev>
References: <293894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293894#issuecomment-1984388119
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xworld21 Any guesses why texlive-test-dvisvgm fails on darwin?

It seems like dvisvgm is not linked to Ghostscript:
```ShellSession
$ dvisvgm --version=1
dvisvgm 2.13.3
--------------
brotli:    1.0.9
clipper:   6.2.1
fontforge: 20160721
freetype:  2.13.2
kpathsea:  6.3.4
potrace:   1.16
xxhash:    0.8.1
zlib:      1.3
```
A proper installation would show `Ghostscript: 10.2.1` or something. It explains why it fails on darwin (good test!). I'll investigate this weekend.
