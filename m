From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.attrTag: expose suboptions at correct level
Date: Sun, 22 Jun 2025 20:34:02 +0000
Message-ID: <419081.c2994434545@nixpkgs.nixlore.dev>
In-Reply-To: <419081@nixpkgs.nixlore.dev>
References: <419081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419081#issuecomment-2994434545
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @sodiboo. Your explanation makes sense.
It seems that I made that part of the implementation complicated by mistake. I don't recall anything special about it. I probably just assumed this was the right thing to return, and didn't discover that it was bad without the right context for this (de facto) niche attribute name.

I'd like to also backport this asap, as I expect the impact of this change to be small anyway. `attrTag` is a young feature, and that changes the tradeoff towards having a correct implementation everywhere, so that any surprises aren't delayed, e.g. when a contributor forward ports from stable to master.
(For changes/fixes to older parts, I'd consider waiting a few weeks while it bakes on master)
