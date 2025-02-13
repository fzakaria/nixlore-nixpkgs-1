From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Thu, 13 Feb 2025 23:28:13 +0000
Message-ID: <381862.c2657919463@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2657919463
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the label can't be applied to issues automatically.

Is there a technical reason that this is impossible? I would naively assume that a GHA workflow could automatically label PRs that touch files in `lib`. (particularly if there is an assumption that we will have "CI in Nixpkgs to tell people to PR to the new repo instead".)

> no need to evaluate all of Nixpkgs for lib changes,

this makes me a tad uneasy. how do you propose to catch lib changes which result in nixpkgs breakage? (not that such cases are necessarily easily caught currently, I'll admit.)

I think I am mostly curious about the detail of how the syncing will work - if new interfaces are added to lib, how long will it be before they can be used in nixpkgs, for example? ("immediate" automated commits to master? automated PRs daily, weekly, ...? would such PRs be merged automatically, or require review?) and would it become more difficult to test (parts of) nixpkgs against a given lib change?
