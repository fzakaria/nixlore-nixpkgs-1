From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: make sure to copy the new closure when doing test or build
Date: Sat, 30 Nov 2024 18:01:26 +0000
Message-ID: <360491.c2509118451@nixpkgs.nixlore.dev>
In-Reply-To: <360491@nixpkgs.nixlore.dev>
References: <360491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360491#issuecomment-2509118451
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `--target-host` was not supposed to work with `test` or `build` and is being removed in the next PR: #360215.
> > It is not that we can't make it work, but right now it doesn't in `nixos-rebuild` and I don't want to add new features to `nixos-rebuild-ng` (yet). So this is probably something that needs to be redone later.
> 
> Hmm, I use this all the time with the current implementation and it works just fine.

Actually this is true, for some reason they decided to do the copy later:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L826-L828

Ok, I think I will put this in https://github.com/NixOS/nixpkgs/pull/360215 instead and if you can help me test that it works would be great.
