From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.8.2 -> 0.8.2-unstable-2025-04-14
Date: Wed, 09 Apr 2025 19:04:56 +0000
Message-ID: <394720.c2790721969@nixpkgs.nixlore.dev>
In-Reply-To: <394720@nixpkgs.nixlore.dev>
References: <394720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394720#issuecomment-2790721969
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I've been following up on this, partially due to work.
I now see that the first test failing is known, both in [nixpkgs](https://github.com/NixOS/nixpkgs/issues/363753) and [quickwit](https://github.com/quickwit-oss/quickwit/pull/5564).

I've tried my damndest to apply the relevant patches, playing around with `stripLen` and `include` directives, but it seems the patches are dependent on previous commits, which means at best I'd have to point to a commit in the middle of development between versions in order for the build to pass.

As the `quickwit` PR shows that this is in fact a regression related to Rust 1.82+, simply disabling the test is not an option.

Is there any news as to when [quickwit 0.9](https://github.com/quickwit-oss/quickwit/pull/5666) will release? Otherwise I fear this package will have to remain broken until then, which would be a real shame.
