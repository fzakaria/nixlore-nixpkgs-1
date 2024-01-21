From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Sun, 21 Jan 2024 17:40:49 +0000
Message-ID: <278343.c1902706312@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#issuecomment-1902706312
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think 2 extra lines make a difference.

I tested the switching to `fetchFromGitHub` and I tried to test it by autoreconfHook but I'm getting some issues. Apart the building error, the [git building instruction](https://github.com/libyal/libbfio/wiki/Building#git) requires to run [synclibs.sh](https://github.com/libyal/libbfio/blob/main/synclibs.sh) (that cannot be used because it connects to Internet to retrieve and sync libs) and [autogen.sh](https://github.com/libyal/libbfio/blob/main/autogen.sh) that tries to search for `aclocal` in `/usr/bin`. At configure time, which path I should replace `/usr/bin` with, that contains `aclocal`?

PS: why preferring git fetch instead of `fetchurl` that correctly builds the application in this case?
