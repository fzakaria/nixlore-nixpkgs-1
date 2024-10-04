From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Fri, 04 Oct 2024 04:32:57 +0000
Message-ID: <342961.c2392799706@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2392799706
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Full build log](https://privatebin.net/?25aea5fcc7104c21#2kdycmwvkmamCJzjAQEx4fSENyVa88dR1Rq85XhwWyj9)
> 
> [Other logs](https://github.com/restoration578/342961)
> 
> > Of course Nix plays a very large part in all of this.. for example the `ayatana-indicator-datetime` test failed because a directory it created via `mktemp` got wiped out of my `tmpfs /tmp` due to low memory..
> 
> [You could try and set](https://serverfault.com/questions/606185/how-does-vm-overcommit-memory-work)
> 
> ```
> boot.kernel.sysctl = { "vm.overcommit_memory" = 2; };
> ```
> 
> for the kernel to not overcommit memory and then kill the process, resulting in the directory getting wiped, if I understood that correctly.
> 
> Depending on what you value more, time or money, you could try a r8g.metal-24xl / r8g.metal-48xl for fast nixpkgs-review.

Unfortunately don't have the funds to purchase an amazon cloud service, but I have been running a lot of `nixpkgs-review`s on my system with some hard memory limits put in place, so that nix cannot OOM my system. More specifically, I set `MemoryHigh=70%` and `MemorySwapMax=90%` for the nix daemon systemd service to ensure that it cannot eat all my ram, and leaves just enough for tests. This does unfortunately slow the nix-daemon down to a crawl in a lot of long builds, but I prefer this to constant failures anyways.

So far I've been building on loop, as mentioned before, and I'm currently 155/161 built. If all goes well, I'll post the result which should confirm that the derivations aren't the problem, just that Nix exhausted the system too hard.
