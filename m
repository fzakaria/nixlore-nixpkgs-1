From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-modules: keep things sorted
Date: Sun, 04 May 2025 11:27:43 +0000
Message-ID: <401492.c2849160547@nixpkgs.nixlore.dev>
In-Reply-To: <401492@nixpkgs.nixlore.dev>
References: <401492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401492#issuecomment-2849160547
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am generally in favor.

My main concern is with the locale config. I don’t know how to do this right and this might be the right way, but I remember that we had a lot of portability issues with that stuff. It is unclear to me whether there is any locale which we can reliably expect to exist on all devs systems. But apparently we already use C.UTF-8 at one place so using it everywhere does not seem worse.

#### Re: Sorting configuration-common.nix

I would argue that if we want to enforce sorting in a human edited file then we need CI to enforce it. What command did you use to do the sorting?

Our previous approach was: add at random position to avoid merge conflicts as much as possible. But sorting alphabetically achieves a similar goal. Main disadvantage I see is that sometimes it makes sense to sort packages topically and of course enforcing it in CI will annoy people.
