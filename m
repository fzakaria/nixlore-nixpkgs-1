From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Tue, 04 Mar 2025 11:15:24 +0000
Message-ID: <385341.r2657035077@nixpkgs.nixlore.dev>
In-Reply-To: <385341@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#pullrequestreview-2657035077
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the wrong way around.

We use `fetchurl` instead of `fetchzip` in the binary variant and `tar --create` in the source variant, only to then unpack them again in `electron.passthru` (?)

Quoting <https://github.com/NixOS/nixpkgs/pull/385341#discussion_r1974358608>, a review where this was already pointed out:
> That's beyond me. The update script is to complex for me.
>
> Also then we would need to regen all sources which will take a while.

Perfectly understandable that you don't want to touch the update script, no worries.
But given the rough shape electron is in right now and the surprisingly bad maintainer situation, I'd rather defer this until done right and the general situation improves.

I do not see an issue with duplicating a `tar --extract` in a handful of places until then.

Also, the commit message is no longer reflecting the current changes.

Blocking. I hope you can understand.
