From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Mon, 18 Dec 2023 12:41:02 +0000
Message-ID: <273935.c1860395417@nixpkgs.nixlore.dev>
In-Reply-To: <273935@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1860395417
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am okay with the changes. While I generally am also for reducing tech debt where possible, I acknowledge that this touches on a lot of parts of Nixpkgs where I honestly don't think it's easily possible.

One small question though: `union` takes a list of types, yet like `either` it is mostly instantiated with exactly two types. What would be the performance impact of adding a special case there too? (IIRC the big module system has `either` for two types and `oneOf` for more. I could live with `union` and `union2` or `union` and `either`, or even just `union` where the special casing happens internally and transparently.)
