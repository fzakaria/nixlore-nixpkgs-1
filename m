From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.defaultTypeMerge: refactor functor.{payload,wrapped} merging
Date: Sat, 09 Nov 2024 10:00:52 +0000
Message-ID: <350906.c2466154115@nixpkgs.nixlore.dev>
In-Reply-To: <350906@nixpkgs.nixlore.dev>
References: <350906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350906#issuecomment-2466154115
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The need to flip the order isn't obvious to me, can you explain that?

I have two arguments mainly:

1. In this example https://github.com/NixOS/nixpkgs/pull/344216
  
    We have a type that has both `wrapped` and `payload` but the merge function returns the merged `wrapped` early without merging the payload. The other way around would be better. 

2. In the next couple of PRs want to refactor the merge behavior for composed types such that they use payload exclusively.
i.e. `payload.elemType` instead of `wrapped` until we can remove this codepath completely. I have some ideas what we need to change for that. Giving `wrapped` less precedence is also an necessary preparation before one could do that.
