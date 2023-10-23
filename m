From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Mon, 23 Oct 2023 09:12:30 +0000
Message-ID: <262839.c1774757875@nixpkgs.nixlore.dev>
In-Reply-To: <262839@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#issuecomment-1774757875
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> General timeouts are useful and generally an improvement for CI throughput.
> 
> I have two thoughts about this change:
> 
> For how many people is a test without a timeout useful at all? In interactive mode (which could run for days for playing with), the timer is not started, which makes sense.
> As much as i like "maybe" values, we could get rid of this  complexity by simply always having a timeout. And people who want no timeout can still simulate it by setting it to a week or so (and interactive users don't need to touch it at all).

Sounds reasonable!

> 
> The default value of 24 hours is already very relaxed. What is our knowledge about the longest legitimately running test? It might make sense to already use this CI-throughput-improving functionality by setting a useful halfway strict global timeout (as it still can be set to longer times for tests which really need it).

Discussed it on infra and 1 hour seems better.
