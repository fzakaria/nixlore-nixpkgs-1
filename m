From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Wed, 15 Jan 2025 04:30:28 +0000
Message-ID: <373287.c2591626970@nixpkgs.nixlore.dev>
In-Reply-To: <373287@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#issuecomment-2591626970
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you'll want `isString`, because `isStringLike` also accepts path values, which are added to the store when interpolated.

Fair, changed.

> I think in many cases, users of the type will want not just path strings, but absolute path strings.

Yeah, you'll see I am checking if the first character is a `/`. Agreed that this is messy/unclear.

> Perhaps it'd be better to do something like this?
> ```
> pathWith { store = false; absolute = true; }
> ```

I like that. Happy to implement that, but first I'll wait to hear back from @infinisil about the status of the earlier PR you referenced.
