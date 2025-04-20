From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services: thinkfan: run with realtime priority
Date: Sun, 20 Apr 2025 08:21:11 +0000
Message-ID: <400282.c2817058782@nixpkgs.nixlore.dev>
In-Reply-To: <400282@nixpkgs.nixlore.dev>
References: <400282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400282#issuecomment-2817058782
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just my personal view (thinkpad user here, not a hardware engineer):
 
Im not sure if the upstream analysis, that a delayed fan response leads to a system crash, is reproducible with almost any current hardware. AMD and Intel have both measures to suppress this by slow down at hardware rate level - even a rt scheduler process or physical fan / pwm can not respond in any way. (categories apart!)

But there is a good point in there! 
Protect this process systemd side from:
- getting into swap (could led to many ns or even some ms delays under pressure) [MemorySwapMax=0]
- getting killed by OOM [OOMScoreAdjust=1000]

could avoid pointless slowdown of a system under pressure. 

Currently we have a even a  systemd 30s blackout after an internal error or OOM kills the process:
- Restart = "on-failure";
- RestartSec = "30s";

A 30second downtime is a category that could indeed lead to some problems. 
I'm not sure if the (security sensitive) real-time integration (nanosecond response) does help!? 

Maybe some linux kernel specialist can jump in here? 
Maybe I'm totally wrong here. For me pwm response times and cpu-rt are totally different worlds. 

At least, Im very curious how upstream expertise will proceed :+1:
