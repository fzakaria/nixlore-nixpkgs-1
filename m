From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: init at 5.1.3
Date: Sat, 23 Mar 2024 10:16:30 +0000
Message-ID: <298198.c2016438209@nixpkgs.nixlore.dev>
In-Reply-To: <298198@nixpkgs.nixlore.dev>
References: <298198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298198#issuecomment-2016438209
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tested the resulting binary and it seems to be missing qt bindings.
Running `nix-build -A manim-slides --impure` in this branch, then `./result/bin/manim-slides init` returns this error:
```
# <snip>
File "/nix/store/k4rqq4x6h1xg91asc4fm6r9s876jklb4-python3.11-qtpy-2.4.0/lib/python3.11/site-packages/qtpy/__init__.py", line 287, in <module>
    raise QtBindingsNotFoundError from None
qtpy.QtBindingsNotFoundError: No Qt bindings could be found
```
I'll try to fix this in my pr. But we should probably decide on one pr to close, to avoid having duplicates.
