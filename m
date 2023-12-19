From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry with python 3.8 `sphinx-7.2.6 not supported for interpreter python3.8`
Date: Tue, 19 Dec 2023 14:38:45 +0000
Message-ID: <268731.c1862880347@nixpkgs.nixlore.dev>
In-Reply-To: <268731@nixpkgs.nixlore.dev>
References: <268731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268731#issuecomment-1862880347
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pip itself depends on it though. Should something be done about that, like a constraint somewhere?

Pip only depends on sphinx to build the man pages, but it's not necessary to run. In my opinion, we should fix this even if sphinx it's not compatible with Python 3.8. The straightforward fix would be to not build the man pages when Python version is <=3.8. What do you think @anund and @doronbehar ? I can open a PR if you want

PS: I use custom derivation without this change https://github.com/NixOS/nixpkgs/pull/250398/ and pip works fine in Python 3.8
