From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Fri, 11 Apr 2025 03:16:43 +0000
Message-ID: <397604.c2795735086@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2795735086
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A quick look with `git grep --name-only 'makeBinaryWrapper' | xargs grep -C 2 -e --add-flags` reveals that it's _quite a lot_. Enough that in fact I would recommend making a different flag with better behavior rather than trying to fix an existing flag.


As to the concern about existing behavior. 1. the docs say it is a drop in replacement for makeWrapper, and that would include the names of the flags. It could be a new wrapper entirely, we could factor this out into 2 different ones?

Existing behavior was that it only accepted single value arguments with no spaces. You could do an --add-flags that had several single value flags in it, but the moment you want a quoted string with a space in it, that still gets split, and you are out of luck.

So basically all people using it were forced into a restricted set of arguments they could pass, and would sanitize them such that they have no spaces beforehand, otherwise their quoted content with spaces would get all chopped up.

Now they just... dont have to. In theory this allows a superset of behaviors but in very few cases should it affect any existing ones that were actually useable?

But yes, more sweeping checks must be done I agree.
