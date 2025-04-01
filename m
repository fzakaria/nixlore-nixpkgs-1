From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libbytesize
Date: Tue, 01 Apr 2025 13:14:59 +0000
Message-ID: <384581.c2769325820@nixpkgs.nixlore.dev>
In-Reply-To: <384581@nixpkgs.nixlore.dev>
References: <384581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384581#issuecomment-2769325820
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@raboof](https://github.com/raboof) Setting `PYTHONDONTWRITEBYTECODE = 1;` seems to resolve the issue by preventing Python from generating .pyc files during the build. However, from my research, this means that every time a package imports libbytesize, Python will have to recompile the .py files at runtime instead of using precompiled bytecode.
> 
> Would this be an acceptable tradeoff?

Given this is an unmaintained package, it might be a solution, but it's a bit of a last resort: it would be much better to find a way so that the moddate is deterministic.

Poking around a little, I found that commenting out `pythonImportsCheck = [ "bytesize" ]` makes the issue go away. It looks like the `pyc` files aren't built until the `pythonImportsCheck` phase. It would be worth double-checking that in a 'regular' python projects, the `pyc` files are likely created during the `build` phase, and perhaps they then get created with a proper static date or fixed up in a later phase. That might be worth looking into further?
