From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picard: pkgs/by-name migration
Date: Mon, 19 Aug 2024 13:33:51 +0000
Message-ID: <335810.c2296593343@nixpkgs.nixlore.dev>
In-Reply-To: <335810@nixpkgs.nixlore.dev>
References: <335810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335810#issuecomment-2296593343
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems a bit weird to me, as I believe the previous order makes more sense (the elements follow the order they are used in the derivation)

Any argument in the attrs can be overriden. So there isn't a special order to it.
For avoiding duplicated arguments alphabetical order is best.

One exception to this would be phases order, which has hooks being executed in sequence, which causes errors to show up in sequence. There is a validity of using logical order (of hooks) for derivation attributes to match hooks execution.

I can remove the alphabetical ordering if you wish. But I think, alphabetical order is an improvement over no order.
