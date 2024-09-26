From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geos: 3.12.2 -> 3.13.0
Date: Thu, 26 Sep 2024 08:04:56 +0000
Message-ID: <344310.c2376223297@nixpkgs.nixlore.dev>
In-Reply-To: <344310@nixpkgs.nixlore.dev>
References: <344310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344310#issuecomment-2376223297
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MMhh psycopg *also* builds correctly when using nix-build alone. 

The failure with nixpkgs-review is :

```

        ns = await alist(aconn.notifies(timeout=0.0))
>       assert len(ns) == 1
E       assert 0 == 1
E        +  where 0 = len([])
```
They have a timeout of 0 in tests... My bet is that it doesn't work if the machine is under load (which is the case with nixpkgs-review).
