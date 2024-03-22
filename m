From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nssmdns: Fix configuration location
Date: Fri, 22 Mar 2024 10:52:50 +0000
Message-ID: <297755.c2014831839@nixpkgs.nixlore.dev>
In-Reply-To: <297755@nixpkgs.nixlore.dev>
References: <297755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297755#issuecomment-2014831839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes it impossible to configure nssmdns through this file. The `bootstrap.sh` script included in the sources passes the same `--sysconfdir=/etc` as suggested here.
>
> Maybe we should run the script instead? It runs autoreconf so we might be able to drop the autoreconfHook.


We shouldn't do that, as it breaks configureFlags and autoreconfHook solves that better for our phases.

Setting sysconfdir like that is pretty normal.
