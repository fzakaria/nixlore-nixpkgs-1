From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 15 Jul 2025 13:48:23 +0000
Message-ID: <425191.c3073674158@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3073674158
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One issue with this proposal is it makes it impossible for the override to explicitly _not_ include `"."` in the list.
> 
> I thought about this, too, but consider:
> - you can always set `enableTestPaths = [ something ]` without refering to `prev` for a full override without considering previous layers.


I was wrong to say "impossible"... Somehow I momentarily forgot that the prev value must be **explicitly** included in the new value, using `++`.

So if one wanted part of the old value, they could use standard list manipulation tools like `lib.remove`.

The only confusing thing they'd need to know is that `"."` is implicitly added to the actual list, if it was missing or empty.
