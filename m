From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: `ftplib` not reproducible
Date: Mon, 30 Sep 2024 12:42:44 +0000
Message-ID: <345329.c2383082815@nixpkgs.nixlore.dev>
In-Reply-To: <345329@nixpkgs.nixlore.dev>
References: <345329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345329#issuecomment-2383082815
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the directories that only differ in their `stat`s are a red herring, and it's really the differences in `ftplib.cpython-312.pyc`, `ftplib.cpython-312.opt-1.pyc` and `ftplib.cpython-312.opt-2.pyc` that are the issue. There's plenty of `.pyc` files that reproduce successfully.

It's somewhat confusing that the `cpython3/default.nix` has a `reproducibleBuild` flag that is set to `false`, but in fact the package has been reproducible: for example python3-3.11.9 in 24.05 (at 9603a116b8d554f) seems to be reproducible just fine. Looking at the history it sounds like generating default, unoptimized bytecode used to be nondeterministic (https://github.com/python/cpython/issues/73894), but it is not clear if that's still a problem in Python 3.11 and later.

The problem with ftplib on python312 does not seem new - it already existed at 9603a116b8d554f
