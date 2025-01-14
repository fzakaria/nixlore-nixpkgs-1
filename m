From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Tue, 14 Jan 2025 01:46:46 +0000
Message-ID: <373287.c2588590792@nixpkgs.nixlore.dev>
In-Reply-To: <373287@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#issuecomment-2588590792
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good idea, although the idea seems similar to an earlier PR. Maybe @infinisil knows the status of that?

I think you'll want `isString`, because `isStringLike` also accepts path values, which are added to the store when interpolated.
Supporting derivations also doesn't seem right for a type like this.

I think in many cases, users of the type will want not just path strings, but absolute path strings.
It seems that we're in the process of creating a messy api with many distinct type names for unclear use cases. Perhaps it'd be better to do something like this?
```
pathWith { store = false; absolute = true; }
```

I'd like a more compositional style (e.g. set-like operations on types), but I'm not sure that it's actually nicer for users. Probably the type `description` - ie docs - would suffer as well.
