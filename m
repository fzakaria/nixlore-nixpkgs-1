From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix switch inside a path symlinked to nix store
Date: Mon, 16 Jun 2025 12:29:05 +0000
Message-ID: <417191.c2976470327@nixpkgs.nixlore.dev>
In-Reply-To: <417191@nixpkgs.nixlore.dev>
References: <417191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417191#issuecomment-2976470327
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we always have a bootspec though?

I guess not. There is an internal option to disable it, so there is at least some degree of expectation that it may not exist:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/bootspec.nix#L101-L107

It sure looks like `nixos-version` is dependable, though: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/top-level.nix#L42

> Also reverting this change matches the behavior of old nixos-rebuild that for the last 4 years at least didn't seem to cause any further issue.

I had the idea this was fixing something a little more pervasive. Sounds like I misunderstood by a bit.

> Just checking for the bootspec files or anything else will still cause the bad behavior of `nixos-rebuild switch` just randomly failing inside some directories, the only change is that it will not break the whole system. I would prefer to make sure that `nixos-rebuild` always works.

Fair point. Though I do think if the error message mentions it may be caused by running from the nix store it's not much of an issue.
