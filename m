From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix consumers clang-19 build
Date: Sat, 04 Jan 2025 10:51:12 +0000
Message-ID: <370547.c2571251904@nixpkgs.nixlore.dev>
In-Reply-To: <370547@nixpkgs.nixlore.dev>
References: <370547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370547#issuecomment-2571251904
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR -- I don't think it matters -- both implementations will generate the same code -- and I don't think there are any complex conflicts in sagelib.


I believe that this change preserves the intent of the original -- provide a complex interface which can be used in lcalc and for which callers can use the same complex interface. I don't think it was the intention of the author to provide a complex interface to leak into other libraries.

now that the interface is separate from the stl what we aren't seeing are any errors trying to combine the types from the two implementations -- otherwise we'd see type errors about trying to assign a std::complex to an lcalc::complex.

additionally, this seems to be included only in the python interface to `lcalc`:

https://github.com/sagemath/sage/blob/develop/src/sage/libs/lcalc/lcalc_Lfunction.pxd
`lcalc_sage.h` which only includes`lcalc/L.h`

I'm doing a local build so I can see what the `pxd` file expands to. but from what I can tell there weren't any conflicts.

I don't think that either implementation really matter as the code is going to end up getting compiled to the exact same thing.
