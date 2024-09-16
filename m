From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 14:51:39 +0000
Message-ID: <342072.c2353150937@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#issuecomment-2353150937
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, the change in `cpuTime` seems to be within the measurement noise, given that the new eval report has a “before” value almost as good as the “after” value of the previous report.

I'm currently running the same performance measurements on my workstation, on an isolated (physical) core to minimize measurement noise; if anyone is curious and/or wants to reproduce this at home:
- I wrote a quick [measurement script] to easily (re)run future measurements ;
- it must be ran within a checkout of nixpkgs, with ofborg's [`outpaths.nix`] in the working directory
- the relevant options on the kernel's cmdline are `isolcpus=10,22`, `nohz_full=10,22`, and `rcu_nocbs=10,22`
  10 and 22 being the logical cores exposed by one physical core on that machine

[measurement script]: https://gist.github.com/nbraud/f3f77e48172ef1db15527cb07ae97ade
[`outpaths.nix`]: https://raw.githubusercontent.com/NixOS/ofborg/5a4e743f192fb151915fcbe8789922fa401ecf48/ofborg/src/outpaths.nix

PS: That may take a while though, my workstation apparently doesn't have quite enough RAM to comfortably do this.

PS: I guess that may be a worthy addition to `maintainers/scripts/` ?
