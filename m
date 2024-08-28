From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: fix darwin builds
Date: Wed, 28 Aug 2024 18:23:54 +0000
Message-ID: <337681.c2315995819@nixpkgs.nixlore.dev>
In-Reply-To: <337681@nixpkgs.nixlore.dev>
References: <337681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337681#issuecomment-2315995819
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not to discourage you from trying, but it's worth noting that I am pretty sure no one has tried (successfully, at least) to build `python311Packages.raylib-python-cffi` for Darwin before because that package has no accommodations for Darwin right now and it would at least need a handful of Darwin libraries to be included as `buildInputs` in order to succeed: https://github.com/electronstudio/raylib-python-cffi/blob/df2bbccb1f2451a601209163fd8d297129eb49d5/raylib/build.py#L163..L165. So you'd be making it work for the first time rather than fixing something that broke.
>
> I'm not very familiar with the various tactics folks use to build Python packages for Nixpkgs so I may be off here, but my gut says it'd be worth patching raylib-python-cffi to use the `dylib`s instead of building `raylib` statically. I am only guessing that would be easier since in the context of Nixpkgs we can control linking and search paths so dynamic vs. static is less of a concern but I don't know the exact reason why raylib-python-cffi requires a static build of raylib.

https://github.com/user-attachments/assets/7ddb0060-8ead-4944-a02b-e5dd69caac74
Reporting back with `raylib-python-cffi` working :) Do I add the fix here or make another PR?
