From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Wed, 29 Oct 2025 08:42:05 +0000
Message-ID: <422272.c3460392913@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3460392913
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like @infinisil s approach, had something like this in mind

This goes in hand with changing `optionAttrSetToDocList'` and `getSubOptions` the return value should not only return options. To break recursion. Counting depth is 'easy' but the more correct solution is not far off from that i think and uses the same proposed interface.

It should allow types to return named `models` (i.e. `Car`) that allow for recursive `Car` references inside and outside of `Car`
our current tooling can simply ignore those for now. More sophisticated option rendering can be developed after that.

That would solve type recursion problems in general, `either` could be the first type to implement that new interface.
