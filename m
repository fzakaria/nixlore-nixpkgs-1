From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua,uiua-unstable: useFetchCargoVendor
Date: Sat, 25 Jan 2025 10:21:36 +0000
Message-ID: <376519.r2573987646@nixpkgs.nixlore.dev>
In-Reply-To: <376519@nixpkgs.nixlore.dev>
References: <376519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376519#pullrequestreview-2573987646
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I have also seen useFetchCargoVendor being slower. However, we are under time pressure here. Either we break FODs (violating a Nix invariant and thus having a very long tail of people discovering their FODs are broken far into the future when they happen to build them uncached), or we delay updating Rust.

We agree that it would technically be possible to update the hashes as part of the rust 1.84 update right, instead of switching to `useFetchCargoVendor`, at least technically? 

I totally see that doing that would be another 1.80 and may be out of scope for this rust bump (and a lot of work in general every time they break it), and shouldn't be blocking to solve this, but long-term I'd prefer to avoid that cost, and assuming `useFetchCargoVender` is likely just a bunch of nix that will never really be as fast, it would be nice to have options to avoid this in the future, since it clearly incurs a significant performance cost.

Considering ~2000 packages so far, if the increase is just 45 seconds that's 25 hours added for building all those packages in aggregate if done in series... That's a lot, even if this is a very bad first approximation of the real cost. 

Anyways thanks for the clarification, here's a LGTM

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
