From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3packages.openai-triton-no-cuda not importable
Date: Tue, 23 Jan 2024 14:58:57 +0000
Message-ID: <283235.c1906231209@nixpkgs.nixlore.dev>
In-Reply-To: <283235@nixpkgs.nixlore.dev>
References: <283235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283235#issuecomment-1906231209
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding ptxas: I see that ptxas is explicitly removed from triton via a patch in nixpkgs. I do not know why

Because `ptxas` is unfree and if we kept it we couldn't have Hydra build and cache the package

>  via a patch in nixpkgs

Actually, there should've been a patch merged upstream to make cuda-free usage easier, I don't recall what happened to it at this point.

> triton requires both setuptools and ptxas during import

This sounds wrong, possibly an issue upstream. I think it shouldn't ask for `setuptools` even though triton does do compilation at runtime.

Similarly, there have been patches to make ptxas optional, so it shouldn't be required at import time, only when using cuda-specific features.
