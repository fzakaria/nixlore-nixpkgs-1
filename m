From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: 5.4.6 -> 5.6.2
Date: Sat, 01 Jun 2024 05:12:40 +0000
Message-ID: <315740.c2143298963@nixpkgs.nixlore.dev>
In-Reply-To: <315740@nixpkgs.nixlore.dev>
References: <315740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315740#issuecomment-2143298963
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we still not using [fetchFromGitHub](https://ryantm.github.io/nixpkgs/builders/fetchers/#fetchfromgithub)?

`xz` uses `autoconf` build system and is one of the earliest bootstrap packages. That would pull in `autoreconfHook` with it's dependencies like `perl` and might produce hard to resolvecircular dependencies. That also would increase bootstrap closure and slow down the initial `stdenv` build. Did you try to make it work?
