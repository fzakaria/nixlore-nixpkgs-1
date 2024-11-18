From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Mon, 18 Nov 2024 17:10:23 +0000
Message-ID: <354823.c2483629795@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2483629795
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I'm not sure what you mean. 

I was a bit confused, sorry as well.

With `2.1.0` the build failed with 

```sh
$ nix build .#python3Packages.arxiv
...
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for arxiv-2.1.0-py3-none-any.whl
       >   - feedparser==6.0.10 not satisfied by version 6.0.11
       >   - requests==2.31.0 not satisfied by version 2.32.3
```

Per your suggestions using `2.1.3` builds fine 

```sh
$ nix build --option sandbox false .#python3Packages.arxiv
```

Since upstream relaxed the dependency version requirement [1].

_The sandbox needs to be off since some tests submit http request to arxiv._

Thanks @natsukium, your suggestions are implemented!

[1]: https://github.com/lukasschwab/arxiv.py/commit/7edcd0e8c880f14f2abeb4cbe36686b7f01c05be
