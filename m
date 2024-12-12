From: "shajra" <shajra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 not starting after upgrade to 24.11
Date: Thu, 12 Dec 2024 04:30:56 +0000
Message-ID: <361095.c2537791727@nixpkgs.nixlore.dev>
In-Reply-To: <361095@nixpkgs.nixlore.dev>
References: <361095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361095#issuecomment-2537791727
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem too.

Here's my hardware:
```
❯ lspci -nn | grep VGA
00:02.0 VGA compatible controller [0300]: Intel Corporation TigerLake-LP GT2 [Iris Xe Graphics] [8086:9a49] (rev 01)
```

The fact I have an Xe GPU might have been a factor in my exposure to this problem.

The workaround that worked for me was discontinuing the use of the "intel" driver and just using the default "modesetting" one (dropping explicit configuration of `services.xserver.videoDrivers` and just taking the defaults).

I'm not sure what exactly changed between 24.05 and 24.11 that made the "intel" driver no longer work. The kernel version only bumped up slightly from 6.6.59 to 6.6.63, and I don't believe the version of X bumped at all. I'm guessing answering that would be part of closing this ticket.

After that, I'm unsure what the trade-offs are between using "intel" and "modesetting."  I'm still reading up on that online.  With "modesetting" the glxgears demo seems to be working fine.  I don't remember my original decision to use "intel" being that informed.  But maybe in my situation, I should be using "modesetting" independent of this ticket?
