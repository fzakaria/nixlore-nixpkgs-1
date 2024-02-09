From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] winePackages{unstable,staging}: 9.0 -> 9.2, cleanup
Date: Fri, 09 Feb 2024 23:55:24 +0000
Message-ID: <286580.c1936751067@nixpkgs.nixlore.dev>
In-Reply-To: <286580@nixpkgs.nixlore.dev>
References: <286580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286580#issuecomment-1936751067
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies for not getting back sooner re: Darwin supported flags. https://github.com/NixOS/nixpkgs/pull/287609 ended up taking more time than expected. I looked back over the `darwinUnsupportedFlags`, and I think the set of flags is fine. Core Text is used on Darwin instead of fontconfig. x11 support should work, but it doesn’t make a lot of sense. The others are all Linux-specific (or not relevant to Darwin).

I’ll take care of libpcap plus the other Darwin cleanups once I’m properly able to specify the SDK version and deployment target. Those cleanups will also include the patches needed to support https://github.com/NixOS/nixpkgs/issues/236414.

The only other question I have is whether this should be bumped to Wine 9.2, which just came out a few hours ago.
