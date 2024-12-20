From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.11.18.00 -> 2024.12.09.00
Date: Fri, 20 Dec 2024 00:08:56 +0000
Message-ID: <362234.c2555990398@nixpkgs.nixlore.dev>
In-Reply-To: <362234@nixpkgs.nixlore.dev>
References: <362234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362234#issuecomment-2555990398
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar when you tested wangle against staging-next did you bring over the other libraries too? Fb's codebase is rather intertwined and pretty much require each library to always be on the same tag.

That's what I imagined, and I didn't do that. I took only the updates to the packages I listed above to be failing on `staging-next`, because I suspect that updating the other libraries would really cause more then 1000 rebuilds (and not less then that).

> I'm not too knowledgeable about the branching rules in the nixpkgs repo (other than "something that causes a large amount of rebuilds go into staging else use master", and also the release branches), so I'll defer to your opinion on if this should go into staging-next.

I'm too not sure what to do here, hence I ask for @vcunat's advice on the idea of merging all of the updates to `staging-next`, although it will cause many more rebuilds and exhaust Hydra a little bit, because it seems that many packages are subsequently broken by the failures I listed above, although some other packages updated here don't fail.
