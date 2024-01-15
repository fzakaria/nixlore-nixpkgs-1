From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproc: fix build, add upstream patches for gcc-13
Date: Mon, 15 Jan 2024 16:55:55 +0000
Message-ID: <281163.c1892515193@nixpkgs.nixlore.dev>
In-Reply-To: <281163@nixpkgs.nixlore.dev>
References: <281163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281163#issuecomment-1892515193
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281163` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- zrythm

  4 packages built:

- lite-xl
- micromamba
- reproc
- sonic-pi

The `zrythm` failure looks unrelated (?):
```
error: builder for '/nix/store/18ny1f7x0vddjmprjr1h1pcmcw9gvj2d-zrythm-1.0.0-beta.4.9.1.drv' failed with exit code 1;
       last 10 log lines:
       > In file included from ../ext/nanovg/fontstash.h:263:
       > ../ext/nanovg/stb_truetype.h: In function 'stbtt_GetGlyphSDF':
       > ../ext/nanovg/stb_truetype.h:4675:54: warning: 'res[2]' may be used uninitialized [-Wmaybe-uninitialized]
       >  4675 |                         px = it*it*x0 + 2*t*it*x1 + t*t*x2;
       >       |                                                     ~^~
       > ../ext/nanovg/stb_truetype.h:4630:28: note: 'res[2]' was declared here
       >  4630 |                      float res[3],px,py,t,it;
       >       |                            ^~~
       > [97/574] Generating data/appdata-xml-in-tmp with a custom command
       > ninja: build stopped: subcommand failed.
```
