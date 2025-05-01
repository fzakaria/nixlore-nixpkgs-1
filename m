From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: update derivation hashes
Date: Thu, 01 May 2025 19:02:05 +0000
Message-ID: <403390.c2845514791@nixpkgs.nixlore.dev>
In-Reply-To: <403390@nixpkgs.nixlore.dev>
References: <403390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403390#issuecomment-2845514791
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the caching is just too aggressive for this situation; both Hydra and the binary builder must have not even tried the new URL once they realized they had an artifact with the "correct" SHA.

I find this quite counter-intuitive, but it might be an OK trade-off to save some of bandwidth/money. Perhaps a CI check that builds the formula without the cache is just too expensive, unfortunately.
