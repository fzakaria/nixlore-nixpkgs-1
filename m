From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 10:37:43 +0000
Message-ID: <419188.c2995897520@nixpkgs.nixlore.dev>
In-Reply-To: <419188@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#issuecomment-2995897520
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a fixup for a different approach: Stop all approximation, but just request the current limits repeatedly and use those. This will work much better when I start a job shortly before the rate-limit-reset, and then need a bit more requests than I have - the old static reservoir would have still waited for an hour. This one should finish much quicker.

(still untested)

WDYT of the approach?

Edit: Force push just changed the implementation a bit with more logging etc, but not the approach.
