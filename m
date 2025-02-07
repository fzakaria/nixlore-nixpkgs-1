From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 07 Feb 2025 21:32:44 +0000
Message-ID: <376176.c2644168139@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2644168139
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you all for the work done already!
> 
> I'm testing this locally and as noted the nixos module works with sandboxing disabled. I also updated to the latest grist version (1.3.3) which includes your PR Scandiravian and tested without the patch and things seem to work. The diff is [here](https://gist.github.com/Erethon/fa022666177e28801e34058337696a0b).
> 
> I'll try looking at the sandboxing issue next.

That's really great; I appreciate your help!

I've done some more work on the PR this week and gotten a little bit further with the sandbox, though the progress is due to changes to `run.py` upstream, which I'm not a big fan of. 

The most important difference is that I mounted the nix store in the `runsc` sandbox, which fixed the `python not found` error, though `grist` now times out. I think this is due to the `Ready` message either not being send or read correctly.

I can share my changes when I'm back in the office Monday, though you might have gotten past where I am by then.

Once again, thanks for helping out with this ❤️
