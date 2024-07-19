From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Fri, 19 Jul 2024 19:16:21 +0000
Message-ID: <323549.c2239964930@nixpkgs.nixlore.dev>
In-Reply-To: <323549@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#issuecomment-2239964930
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also like to see some bench results for your current `filterMap` implementation using `foldl'` compared to an implementation using `filter` & `map` and an implementation using `concatMap`.

`filter` and `map` basically causes you to iterate the list twice, so I can't imagine it would be competitive, performance wise. `foldl'` and `concatMap` are both builtins, however, so their comparison might be a bit more interesting. I might be able to put together a quick and dirty benchmark.
