From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trafficserver: 9.2.5 -> 9.2.6
Date: Wed, 13 Nov 2024 22:52:18 +0000
Message-ID: <355733.c2474986586@nixpkgs.nixlore.dev>
In-Reply-To: <355733@nixpkgs.nixlore.dev>
References: <355733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355733#issuecomment-2474986586
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on this on too and the configure script for this release was broken on Darwin, leading to linker errors. Using `autoreconfHook` fixed it.

Browsing past upstream issues, it appears that this has happened several times in the past. So maybe it's a good idea to always use `autoreconfHook`.

https://github.com/apache/trafficserver/pull/8556#issuecomment-995319215

This might eliminate the need to patch the configure script, but I haven't gotten around to confirming that yet.
