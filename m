From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remove cov-core, nose-cov and fix their dependencies
Date: Tue, 21 Nov 2023 08:22:01 +0000
Message-ID: <267495.c1820438572@nixpkgs.nixlore.dev>
In-Reply-To: <267495@nixpkgs.nixlore.dev>
References: <267495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267495#issuecomment-1820438572
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this.
It looks like `nose-cov` can be easily removed as you said.
As for the other two, I looked at the source code and they don't seem to need `cov-core` anymore.
In the first place, we don't need it because `cov-core` is a package for testing and we don't need to measure coverage in the nixpkgs check phase.
So, for these two packages, you can just remove `cov-core` from the input.

Since this change is not large, you can easily check all changes using [nixpkgs-review](https://github.com/Mic92/nixpkgs-review).
