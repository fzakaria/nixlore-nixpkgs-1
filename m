From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Wed, 18 Jun 2025 04:26:36 +0000
Message-ID: <413892.r2937669105@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#pullrequestreview-2937669105
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> ### Why not infer the mapping automatically?
> 
> Basically the same reasons we have `passthru.tests.nixos`.
> 
>     1. Too costly. We'd have to evaluate all tests to figure out which ones changed.
> 
>     2. For some modules it is not feasible to run all affected tests, because that set is too large. We need a representative smaller set.
> 
>     3. This could perhaps be scripted as a one-off or infrequent process that updates the mapping, but then it is _time of all evals_ * *number of files under `nixos/`... And then there's still some risk that it's not a good mapping for some reason. Doesn't solve (2)

This reasoning makes sense to me.

I tested the interface and it works fine. I think it's a good idea in general.

Reviewed-by: DavHau <DavHau@users.noreply.github.com>
