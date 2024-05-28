From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Tue, 28 May 2024 17:20:28 +0000
Message-ID: <314058.c2135758956@nixpkgs.nixlore.dev>
In-Reply-To: <314058@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#issuecomment-2135758956
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It'd help to quantify that impact.
> 
> Not sure how representative this'll be,

The CPU time and even the GC stats need to be taken with a grain of salt, but the other stats are good proxies for performance. (except concats, which is too specific)
IMO this improvement is worth the cost. :+1: 

I wonder what's the cost of the implicit `{ _module.args.name = last loc; }` that we have in `submodule`, which is technically unnecessary after this, but that might be hard to test, and I don't think we should act on it anyway.
