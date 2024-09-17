From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Enable cgroups delegation
Date: Tue, 17 Sep 2024 09:54:44 +0000
Message-ID: <339310.c2355117694@nixpkgs.nixlore.dev>
In-Reply-To: <339310@nixpkgs.nixlore.dev>
References: <339310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339310#issuecomment-2355117694
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we don't want `KillMode=process` unless `nix-daemon` stores bookkeeping of what nix-build processes it spawned as on disk state.  

If nix-daemon dies we probably want the builds to die too? Unless it's smart enough to carry on after a restart like docker is .

The OOM adjust makes sense. We might also want to set MemoryMin= on nix-daemon to give it some dedicated memory to work with under memory pressure. 

That makes me think though. Does eval run in nix-daemon or does it run in a separate process that the nix daemon spawns under a new cgroup? As eval is quite extremely heavy on memory it might be interesting to have it in a cgroup so we can make sure an eval eating all memory gets killed promptly without killing the entire daemon and any other builds in progress.


Or does nix-daemon not do eval at all? It happens in the nix-build command itself right? In that case we're all good.
