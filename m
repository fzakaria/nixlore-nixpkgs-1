From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Wed, 07 Aug 2024 14:06:15 +0000
Message-ID: <332752.c2273564282@nixpkgs.nixlore.dev>
In-Reply-To: <332752@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#issuecomment-2273564282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * compression level is unclear. `zopfi` and `brotli` default to max, but with `zstd` it's different -- should we use 3? 6? 19? 22? Ultra? Higher decompression levels require more memory.

We don't set any levels on the other compression tools, just stick to the default which should be good enough.

> I have read somewhere (can't find links handy) that for web server case, zstd may not be as useful as brotli due to longer decompression speed, but I may be wrong here.

That is already a problem with fzip/brotli. Sometimes one over the other is smaller/faster to decompress. I am not sure if nginx has some options to choose one over the other. It is all controlled by the Accept-Encoding header.
