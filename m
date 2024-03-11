From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncpg: fix build and bump minimum Python version
Date: Mon, 11 Mar 2024 12:25:40 +0000
Message-ID: <294645.c1988323698@nixpkgs.nixlore.dev>
In-Reply-To: <294645@nixpkgs.nixlore.dev>
References: <294645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294645#issuecomment-1988323698
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing in versions prior to 3.11 specifically because of [this compatibility code](https://github.com/MagicStack/asyncpg/blob/74f3a0031532b314d9141b6de12aa74db7726b3d/asyncpg/_asyncio_compat.py#L13) that imports `async-timeout` for older versions of Python.
