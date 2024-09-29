From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Sun, 29 Sep 2024 08:04:15 +0000
Message-ID: <340707.c2381251913@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2381251913
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the original motivation I had for fixing gmt was trying out `gmt histogram`:

https://docs.generic-mapping-tools.org/latest/histogram.html

It doesn't work:
```
$ ./result/bin/gmt histogram table.txt
gmt [ERROR]: Shared GMT module not found: histogram

ERROR: No module named histogram was found.  This could mean one of four cases:
  1. There actually is no such module; please check your spelling.
  2. You used a modern mode module name while running in GMT classic mode.
  3. Module exists in the GMT supplemental library, but the library could not be found.
  4. Module exists in a GMT custom library, but none was specified via GMT_CUSTOM_LIBS.
Shared libraries must be in standard system paths or set via environmental parameter LD_LIBRARY_PATH.
```
But if I run:
```
$ ./result/bin/gmt histogram
gmt histogram [core] 6.5.0 [64-bit] [MP] - Calculate and plot histograms

usage: gmt histogram [<table>] -Jx|X<args> -T[<min>/<max>/]<inc>[+i|n] [-A] [-B<args>] [-C<cpt>[+b]]
...
```
@autra do you use gmt directly? or only as a dependency? Maybe you'd have an idea how to install this histogram module? It might be a cmake flag missing ...
