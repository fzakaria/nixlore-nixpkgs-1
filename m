From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 15:38:16 +0000
Message-ID: <311971.c2112882436@nixpkgs.nixlore.dev>
In-Reply-To: <311971@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#issuecomment-2112882436
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for doing this. 

Thank you for reporting. This issue only got solved because you reported first, then kindly @rorosen offered most of the solution. Then, I had just enough bandwidth to get this trigger part done.
Thanks everyone for the cooperation.

> I still have a full nix setup sitting on disk waiting to go into production.

As we get to learn problems, we may fix it. My production scenario is not critical, K3s is currently working for me. But nothing serious would break if I lost my cluster. But so far, it is working. I have also faced this issue you reported, but I can quickly recover my cluster if necessary. (With automated routines) And rebooting a host is not something done often. So the issue would seldom creep up for me. Still, a good fix.

> Are you able to confirm that umount and networking turn down after the shutdown script?

`k3s-killall.sh` script takes care of that. Was tested [here](https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2094674517) by @rorosen . (I also had looked into that when I reviewed that PR and it seemed to work fine.)

My understanding here is that as containers are running, they should be gracefully stopped before shutdown, and `k3s-killall.sh` is the means for that. When failing to stop containers, it likely would be an issue with `k3s-killall.sh`. So the trigger still makes sense.
In an ideal scenario, we should create a test for testing for regression on this.

> I think that's it for the spindown, but I don't know if there's other supporting mechanisms in nix that need to be there to support the cluster at shutdown.

I have tested current solution triggers `k3s-killall.sh` before shutdown. Shutdown is even being delayed for it.

Ideally, if you could do your own testing here it is best. As we are limited on resources, I may make mistakes or come short and any help is appreciated.
