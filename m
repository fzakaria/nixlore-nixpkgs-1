From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoconfCacheHook: init (skips configure checks)
Date: Tue, 04 Nov 2025 17:44:44 +0000
Message-ID: <406509.c3487313046@nixpkgs.nixlore.dev>
In-Reply-To: <406509@nixpkgs.nixlore.dev>
References: <406509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406509#issuecomment-3487313046
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a great idea, but it also would be very tricky since checks in one package may not have the exact semantics of another.
https://jmmv.dev/2022/06/autoconf-caching.html
> aching configure results willy-nilly can cause random build failures because the checks performed by one package aren’t necessarily equivalent to similar-looking checks in another. An obvious case is when the results of a check depend on the results of a previous check: for cache correctness, any two scripts need to run these two checks in the same order, but there is no guarantee that they’ll do so.
