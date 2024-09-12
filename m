From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 18:17:43 +0000
Message-ID: <341237.c2346952988@nixpkgs.nixlore.dev>
In-Reply-To: <341237@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#issuecomment-2346952988
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a legit problem here, 

I agree, we should support the case of manually calling `chicken-install` most importantly for private eggs or during the development. But we should discourage the installing of already packaged eggs via this method because if any of the dependencies contain links to native libraries, the whole thing will not work.

> prefix vs. suffix?

If we ever decide to continue with this, I would prefer suffix. That way, only missing dependencies get filled in while the user is able to place a modified version of an already existing egg in that directory and see the change directly.

> Should we make these defaults and attempt to make chicken-install work out of the box?

We should follow upstream as close as possible on path choices.

https://wiki.call-cc.org/man/5/Extension%20tools#changing-the-repository-location

here it says `/usr/local/lib/chicken/9/` could be a choice so that would translate to `$HOME/.local/chicken/${toString chicken.binaryVersion}/"` ? Maybe it should even respect `XDG_DATA_DIRS`.
