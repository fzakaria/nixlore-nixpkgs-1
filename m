From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua,uiua-unstable: useFetchCargoVendor
Date: Sat, 25 Jan 2025 11:36:23 +0000
Message-ID: <376519.c2613936568@nixpkgs.nixlore.dev>
In-Reply-To: <376519@nixpkgs.nixlore.dev>
References: <376519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376519#issuecomment-2613936568
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We agree that it would technically be possible to update the hashes as part of the rust 1.84 update right, instead of switching to `useFetchCargoVendor`, at least technically?

It would be possible, but it would have other bad consequences.  All out of tree derivations using the old mechanism would all be silently broken in ways that could take months to notice.  To avoid this, we need to deprecate it, and to do that, we need to stop using it in Nixpkgs.

> I totally see that doing that would be another 1.80 and may be out of scope for this rust bump (and a lot of work in general every time they break it), and shouldn't be blocking to solve this, but long-term I'd prefer to avoid that cost, and assuming `useFetchCargoVender` is likely just a bunch of nix that will never really be as fast, it would be nice to have options to avoid this in the future, since it clearly incurs a significant performance cost.
> 
> Considering ~2000 packages so far, if the increase is just 45 seconds that's 25 hours added for building all those packages in aggregate if done in series... That's a lot, even if this is a very bad first approximation of the real cost.

It's Python code.  I don't see why it couldn't be fast.  Right now I don't even know that it's doing parallel downloads.

@TomaSajt WDYT?
