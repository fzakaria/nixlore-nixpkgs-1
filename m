From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: disable tests on FreeBSD
Date: Sun, 21 Jul 2024 03:46:17 +0000
Message-ID: <328776.c2241448814@nixpkgs.nixlore.dev>
In-Reply-To: <328776@nixpkgs.nixlore.dev>
References: <328776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328776#issuecomment-2241448814
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was so wrong about the cause of this, it's worse than I thought.

We actually patch out the code that would make this work in cpython ([here](https://github.com/NixOS/nixpkgs/blob/93d0d593bd41009fda4ae79500e83ca63f55cbd3/pkgs/development/interpreters/python/cpython/3.12/no-ldconfig.patch]), [here](https://github.com/NixOS/nixpkgs/blob/93d0d593bd41009fda4ae79500e83ca63f55cbd3/pkgs/development/interpreters/python/cpython/default.nix#L304-L308)) because it is usually useless and slows down startup. CPython on Linux has an [extra case](https://github.com/python/cpython/blob/3.12/Lib/ctypes/util.py#L306) that invokes ld in order to do what could also have been done with gcc, in case the gcc case fails. I think this is why it works on Linux.

Several questions remain:
- Was this final fallback present when the nixpkgs patch was made to cpython?
- If not, should it be patched out too?
- If so, should it be duplicated for FreeBSD?
