From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Sun, 08 Sep 2024 12:02:04 +0000
Message-ID: <317858.c2336659158@nixpkgs.nixlore.dev>
In-Reply-To: <317858@nixpkgs.nixlore.dev>
References: <317858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317858#issuecomment-2336659158
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't want to force an update of the validation function for every new release, only for new release schedules. To be fair, the previous version of this PR [looked quite a bit simpler](https://github.com/NixOS/nixpkgs/compare/c8cb7ad52437845aa424eb48611ae5861c5845b9..c441bc20c90845b15967ceca405294fe6374ecf7), but didn't account for the earlier, more volatile, release schedules from before stateVersion was introduced. For those, a list would definitely be simpler, but I wanted to avoid having two competing ways to list a version (exhaustive list for early versions, then schedules for more recent ones), so I shoehorned them into the schedule list as well, even though a few of them only had a single release in their respective schedule. I'm not perfectly happy with it, but tried the split approach and liked it less. :/
