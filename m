From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhsenv-bubblewrap includes /usr/lib and /usr/lib32 in LD_LIBRARY_PATH
Date: Thu, 26 Oct 2023 12:00:06 +0000
Message-ID: <262775.c1780972711@nixpkgs.nixlore.dev>
In-Reply-To: <262775@nixpkgs.nixlore.dev>
References: <262775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262775#issuecomment-1780972711
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears things in ld.so.cache is only generated if they're referred to with their `SONAME`. So in this case `libtinfo.so.5` is not found because the cache contains only `libncursesw.so.5` but no `libtinfo.so.5`. It appears that in this case using `LD_LIBRARY_PATH` is essential for ld.so to be able to discover `libtinfo.so.5`.

This is unfortunate because this means that #263201 is breaking. If `LD_LIBRARY_PATH` is absent then the program cannot find the so, if it's present then it takes priority over `RUNPATH` in elfs and break things that's linked to a specific glibc version. I feel that we want something that has similar semantics to `LD_LIBRARY_PATH` but has lower priority than `RUNPATH`, but I don't think this thing exist.
