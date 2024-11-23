From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Sat, 23 Nov 2024 00:23:50 +0000
Message-ID: <357681.c2495140191@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2495140191
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're talking about a list `fallback` variant, then I would definitely want it to be a separate function yeah. I feel like it should be as close to the original `if then else` as possible and not allocate extra thunks or loop without early exit.

It's worth considering a name that would be applicable to both variants in that case, though that certainly makes thing more difficult. Maybe `fallbackChain`/`fallbackList`/`lib.lists.fallback`?

I don't know... Personally I feel like the vast majority of the time I just want the basic `fallback a b` so I'm not really all that invested in the list variant.
