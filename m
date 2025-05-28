From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoconfCacheHook: init (skips configure checks)
Date: Wed, 28 May 2025 02:36:29 +0000
Message-ID: <406509.c2914710365@nixpkgs.nixlore.dev>
In-Reply-To: <406509@nixpkgs.nixlore.dev>
References: <406509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406509#issuecomment-2914710365
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does this need?

If this hook is turned on by default (as done on this PR), then the ignore list needs to be curated further, by:
- mass rebuilding as many packages as possible
- checking which packages broke and identifying bad cache entries
- add these cache entries to the ignore list
- then re-trigger the mass rebuild

A hydra instance that I can work with to identify these issues could be useful.

Alternatively we could shortcut this, by not enabling the hook by default and instead selectively using it in packages. That way there is no risk in breaking anyone packages, but it also reduces the impact.
