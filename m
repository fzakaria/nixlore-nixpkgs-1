From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Fri, 24 Oct 2025 16:15:20 +0000
Message-ID: <422272.r3377626205@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#pullrequestreview-3377626205
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To make it non-breaking i would expect something like this to pass:
>
> […]
>
> Please add some of the cases you'd expect it to support to: `lib/tests/modules.sh`

I agree, test cases that assert how specific recursive and non-recursive type definitions should behave would be extremely helpful; both for iterating on an implementation and for confidence to merge.

Don't forget we can also test that expected failure modes produce the correct error messages.

> 1. Track recursion depth and abort once it reaches some `limit` 
> 2. Keep a doc-index of traversed nodes (by id/name by user), if an id is traversed again, stop and render a doc-reference to the item in the doc-index. 

These sound like reasonable approaches for _detecting_ unhandled recursion, so that we can display a deprecation message (error or warning).

> 3. Introduce a new either type

Introducing a new `either` type would work, and avoids the need for deprecation, detection, or breaking changes. But it would be a massively disruptive transition, and we'd struggle to come up with better names than `either` and `oneOf`.
